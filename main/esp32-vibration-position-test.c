#include <stdio.h>
#include "freertos/FreeRTOS.h"
#include "freertos/task.h"
#include "esp_log.h"
#include "driver/gpio.h"
#include "esp_timer.h"

static const char *TAG = "gpio_test";

// 引脚定义
#define LEFT_SENSOR_PIN    GPIO_NUM_3
#define RIGHT_SENSOR_PIN   GPIO_NUM_5

// 时间戳记录
static volatile uint64_t left_trigger_time = 0;
static volatile uint64_t right_trigger_time = 0;

// 中断标志
static volatile bool left_interrupt_flag = false;
static volatile bool right_interrupt_flag = false;

// 中断处理函数 - 记录时间戳
static void IRAM_ATTR left_sensor_isr(void* arg) {
    left_trigger_time = esp_timer_get_time();
    left_interrupt_flag = true;
}

static void IRAM_ATTR right_sensor_isr(void* arg) {
    right_trigger_time = esp_timer_get_time();
    right_interrupt_flag = true;
}

// 初始化GPIO中断
static esp_err_t gpio_init() {
    // 配置GPIO1和GPIO5为输入，上升沿触发中断
    gpio_config_t io_conf = {
        .pin_bit_mask = (1ULL << LEFT_SENSOR_PIN) | (1ULL << RIGHT_SENSOR_PIN),
        .mode = GPIO_MODE_INPUT,
        .pull_up_en = GPIO_PULLUP_DISABLE,
        .pull_down_en = GPIO_PULLDOWN_DISABLE,
        .intr_type = GPIO_INTR_POSEDGE, // 上升沿触发（从低到高）
    };

    esp_err_t ret = gpio_config(&io_conf);
    if (ret != ESP_OK) {
        return ret;
    }

    // 注册中断处理函数
    gpio_isr_handler_add(LEFT_SENSOR_PIN, left_sensor_isr, NULL);
    gpio_isr_handler_add(RIGHT_SENSOR_PIN, right_sensor_isr, NULL);

    ESP_LOGI(TAG, "GPIO3和GPIO5上升沿中断已初始化");
    return ESP_OK;
}



// 主任务 - 检查中断标志并输出时间戳信息
static void main_task(void *pvParameters) {
    ESP_LOGI(TAG, "GPIO上升沿时序测试开始...");

    // 初始化GPIO中断
    if (gpio_init() != ESP_OK) {
        ESP_LOGE(TAG, "GPIO中断初始化失败");
        return;
    }

    ESP_LOGI(TAG, "系统就绪！GPIO3和GPIO5上升沿中断已激活。");
    ESP_LOGI(TAG, "连接3.3V到GPIO3/GPIO5来测试时序。");

    // 主循环 - 检查中断标志并计算时间差
    while (1) {
        // 检查左边中断 (GPIO3)
        if (left_interrupt_flag) {
            left_interrupt_flag = false;  // 清除标志
            uint64_t current_time = left_trigger_time;
            ESP_LOGI(TAG, "左边GPIO3触发于%" PRIu64 "微秒", current_time);
        }

        // 检查右边中断 (GPIO5)
        if (right_interrupt_flag) {
            right_interrupt_flag = false;  // 清除标志
            uint64_t current_time = right_trigger_time;
            ESP_LOGI(TAG, "右边GPIO5触发于%" PRIu64 "微秒", current_time);
        }

        // 如果两个都触发了，计算时间差
        if (left_trigger_time > 0 && right_trigger_time > 0) {
            int64_t time_diff = (int64_t)left_trigger_time - (int64_t)right_trigger_time;

            if (time_diff > 0) {
                ESP_LOGI(TAG, "结果：左边先触发%" PRIu64 "微秒", (uint64_t)time_diff);
            } else if (time_diff < 0) {
                ESP_LOGI(TAG, "结果：右边先触发%" PRIu64 "微秒", (uint64_t)(-time_diff));
            } else {
                ESP_LOGI(TAG, "结果：两者同时触发！");
            }

            // 重置时间戳
            left_trigger_time = 0;
            right_trigger_time = 0;
        }

        vTaskDelay(pdMS_TO_TICKS(1)); // 1ms检查一次，超快速响应
    }
}

void app_main(void) {
    // 安装GPIO中断服务
    gpio_install_isr_service(0);

    // 创建主任务
    xTaskCreate(main_task, "main_task", 4096, NULL, 5, NULL);
}
