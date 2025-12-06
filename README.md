# ESP32-C3 GPIO Interrupt Test

简化的GPIO中断测试程序，用于验证GPIO5和GPIO6的下降沿中断功能。

## 🎯 项目功能

- **简化测试版本**: 只测试GPIO5和GPIO6的下降沿中断
- **事件触发**: 当GPIO引脚检测到从高到低的电平变化时输出日志
- **无复杂逻辑**: 移除所有轮询检测、位置判断等复杂功能

## 🔧 硬件连接

### 传感器引脚说明
- **VCC**: 电源正极 (3.3V)
- **GND**: 电源地
- **A0**: 模拟输出 - 输出与振动强度成正比的电压信号 (0-3.3V)
- **D0**: 数字输出 - 当振动超过阈值时输出数字信号

#### 📊 D0数字信号特性
- **阈值控制**: 通过模块上的可调电阻设置振动检测阈值
- **输出逻辑**: 通常为比较器输出，可配置为高有效或低有效
- **触发方式**: 取决于传感器设计，可能是上升沿或下降沿触发

##### 常见的D0信号模式：
- **模式1**: 静止=低电平，振动=高电平 (上升沿触发)
- **模式2**: 静止=高电平，振动=低电平 (下降沿触发，我们当前使用)

### GPIO连接图
```
测试信号源     ESP32C3
-------------------
3.3V ──── GPIO 3  (左边测试)
3.3V ──── GPIO 5  (右边测试)
```

#### 🎯 测试目标
- 分别短接3.3V到GPIO1和GPIO5
- 观察谁先触发，时间差多少微秒
- 验证上升沿中断和时间戳记录功能

### 测试方法
1. **手动测试**: 用杜邦线连接3.3V到GPIO5或GPIO6，观察中断触发
2. **传感器测试**: 连接振动传感器D0到GPIO5/GPIO6，敲击观察输出

### ⚠️ GPIO配置说明
- **GPIO引脚**: GPIO3 (左) 和 GPIO5 (右)
- **输入模式**: 无内部上拉/下拉
- **中断触发**: 上升沿 (GPIO_INTR_POSEDGE) - 从低电平到高电平
- **中断处理**: ISR记录时间戳，主循环计算时间差并输出结果

### 🔧 调试输出
程序会输出以下信息：
- `LEFT GPIO1 TRIGGERED at XXX us` - 左边GPIO1上升沿触发的时间戳
- `RIGHT GPIO5 TRIGGERED at XXX us` - 右边GPIO5上升沿触发的时间戳
- `RESULT: LEFT triggered FIRST by XXX us` - 左边先触发的时间差
- `RESULT: RIGHT triggered FIRST by XXX us` - 右边先触发的时间差
- `RESULT: BOTH triggered SIMULTANEOUSLY!` - 同时触发

#### ⏱️ 时间戳说明
- 使用`esp_timer_get_time()`获取微秒级时间戳
- 计算两个触发事件的时间差
- 确定哪个GPIO先被拉高，精确到微秒

### 🧪 测试方法
1. **直接连接**: 用杜邦线连接3.3V到GPIO5或GPIO6
2. **断开连接**: 观察中断触发日志输出
3. **传感器测试**: 连接振动传感器D0到GPIO引脚，敲击测试

#### ⚠️ 注意事项
- 连接时注意避免短路
- 确保杜邦线连接稳定

## 📋 使用方法

### 1. 环境准备
```bash
# 克隆项目或创建项目
cd /path/to/esp32-vibration-position-test

# 运行开发脚本
./dev.sh help  # 查看帮助
```

### 2. 构建项目
```bash
./dev.sh build
```

### 3. 烧录到ESP32
```bash
./dev.sh flash
```

### 4. 查看运行日志
```bash
./dev.sh monitor
```

### 5. 一键构建烧录
```bash
./dev.sh all
```

## 🎮 测试方法

1. 将两个传感器放置在桌子左右两侧，相距10-30cm
2. 上电启动ESP32
3. 用手指或小锤敲击桌子不同位置
4. 观察串口输出结果

## 📊 输出示例

```
I (1000) vibration_test: Left sensor triggered at 12345678 us
I (1000) vibration_test: Right sensor triggered at 12345978 us
I (1010) vibration_test: Time difference: -300 us
I (1010) vibration_test: ➡️ Hit detected at RIGHT position (diff: -300 us)
```

## ⚙️ 参数配置

### 时间差阈值
在 `esp32-vibration-position-test.c` 中修改：
```c
#define TIME_DIFF_THRESHOLD_US  100  // 微秒
```

### GPIO引脚
在 `sdkconfig.defaults` 中修改：
```
CONFIG_LEFT_SENSOR_PIN=12
CONFIG_RIGHT_SENSOR_PIN=13
```

## 🔍 工作原理

1. **信号检测**: 两个传感器检测振动并输出数字信号
2. **时间戳记录**: ESP32记录每个传感器的触发时间
3. **位置判断**:
   - 左侧传感器先触发 → 敲击左侧
   - 右侧传感器先触发 → 敲击右侧
   - 两个传感器同时触发 → 敲击中间

## 🛠️ 故障排除

### 传感器不触发
- 检查电源连接 (VCC=3.3V, GND连接正确)
- 调整传感器上的灵敏度电位器
- 尝试更大力敲击

### 位置检测不准确
- 调整传感器间距 (10-50cm)
- 修改 `TIME_DIFF_THRESHOLD_US` 值
- 确保传感器牢固固定

### 串口无输出
- 检查USB连接
- 确认ESP32正常启动 (电源灯闪烁)
- 重启ESP32或重新烧录

## 📁 项目结构

```
esp32-vibration-position-test/
├── CMakeLists.txt
├── sdkconfig.defaults
├── dev.sh                 # 开发脚本
├── README.md             # 项目说明
└── main/
    ├── CMakeLists.txt
    └── esp32-vibration-position-test.c  # 主程序
```

## 🎯 技术特性

- **实时响应**: 中断驱动，微秒级精度
- **低功耗**: 仅使用数字输入
- **易扩展**: 可添加更多传感器
- **调试友好**: 详细的日志输出

## 🤝 贡献

欢迎提交问题和改进建议！
