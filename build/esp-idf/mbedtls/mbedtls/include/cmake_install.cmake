# Install script for directory: /Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/usr/local")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "TRUE")
endif()

# Set path to fallback-tool for dependency-resolution.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/Users/norman/.espressif/tools/riscv32-esp-elf/esp-2022r1-11.2.0/riscv32-esp-elf/bin/riscv32-esp-elf-objdump")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/mbedtls" TYPE FILE PERMISSIONS OWNER_READ OWNER_WRITE GROUP_READ WORLD_READ FILES
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/aes.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/aria.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/asn1.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/asn1write.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/base64.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/bignum.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/build_info.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/camellia.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ccm.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/chacha20.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/chachapoly.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/check_config.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/cipher.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/cmac.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/compat-2.x.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/config_psa.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/constant_time.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ctr_drbg.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/debug.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/des.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/dhm.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ecdh.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ecdsa.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ecjpake.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ecp.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/entropy.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/error.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/gcm.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/hkdf.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/hmac_drbg.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/mbedtls_config.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/md.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/md5.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/memory_buffer_alloc.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/net_sockets.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/nist_kw.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/oid.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/pem.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/pk.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/pkcs12.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/pkcs5.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/platform.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/platform_time.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/platform_util.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/poly1305.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/private_access.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/psa_util.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ripemd160.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/rsa.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/sha1.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/sha256.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/sha512.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ssl.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ssl_cache.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ssl_ciphersuites.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ssl_cookie.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/ssl_ticket.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/threading.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/timing.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/version.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/x509.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/x509_crl.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/x509_crt.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/mbedtls/x509_csr.h"
    )
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include/psa" TYPE FILE PERMISSIONS OWNER_READ OWNER_WRITE GROUP_READ WORLD_READ FILES
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_builtin_composites.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_builtin_primitives.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_compat.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_config.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_driver_common.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_driver_contexts_composites.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_driver_contexts_primitives.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_extra.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_platform.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_se_driver.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_sizes.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_struct.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_types.h"
    "/Volumes/NormanData/sdk/esp-idf-v5.0.1/components/mbedtls/mbedtls/include/psa/crypto_values.h"
    )
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
if(CMAKE_INSTALL_LOCAL_ONLY)
  file(WRITE "/Users/norman/CLionProjects/esp32-vibration-position-test/build/esp-idf/mbedtls/mbedtls/include/install_local_manifest.txt"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
endif()
