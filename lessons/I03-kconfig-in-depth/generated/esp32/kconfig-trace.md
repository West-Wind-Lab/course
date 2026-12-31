
## Visible symbols

|   Type | Name                                              |                     Value |  Source  | Location                                                                                                                                                      |
|-------:|:--------------------------------------------------|--------------------------:|:--------:|:--------------------------------------------------------------------------------------------------------------------------------------------------------------|
|    int | `CONFIG_APPLICATION_INIT_PRIORITY`                |                        90 | default  | [zephyr/kernel/Kconfig.device:80](<../../zephyr/kernel/Kconfig.device#L80>)                                                                                   |
|    int | `CONFIG_ARCH_DEVICE_STATE_ALIGN`                  |                         4 | default  | [zephyr/arch/Kconfig:675](<../../zephyr/arch/Kconfig#L675>)                                                                                                   |
|   bool | `CONFIG_ARCH_HAS_WORD_GRANULAR_ACCESS_INSTR_MEM`  |                         y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                              |
|    int | `CONFIG_ARCH_SW_ISR_TABLE_ALIGN`                  |                         4 | default  | [zephyr/arch/Kconfig:738](<../../zephyr/arch/Kconfig#L738>)                                                                                                   |
|    int | `CONFIG_ASSERT_LEVEL`                             |                         2 | default  | [zephyr/subsys/debug/zassert/Kconfig:17](<../../zephyr/subsys/debug/zassert/Kconfig#L17>)                                                                     |
|   bool | `CONFIG_BOOTLOADER_FLASH_XMC_SUPPORT`             |                         y | default  | [zephyr/soc/espressif/common/Kconfig.flash:87](<../../zephyr/soc/espressif/common/Kconfig.flash#L87>)                                                         |
|   bool | `CONFIG_BOOTLOADER_VDDSDIO_BOOST_1_9V`            |                         y | default  | [zephyr/soc/espressif/common/Kconfig.flash:96](<../../zephyr/soc/espressif/common/Kconfig.flash#L96>)                                                         |
| string | `CONFIG_BOOT_BANNER_STRING`                       | "Booting Zephyr OS build" | default  | [zephyr/lib/os/Kconfig:162](<../../zephyr/lib/os/Kconfig#L162>)                                                                                               |
|   bool | `CONFIG_BOOT_BANNER`                              |                         y | default  | [zephyr/lib/os/Kconfig:154](<../../zephyr/lib/os/Kconfig#L154>)                                                                                               |
|    int | `CONFIG_BOOT_DELAY`                               |                         0 | default  | [zephyr/lib/os/Kconfig:169](<../../zephyr/lib/os/Kconfig#L169>)                                                                                               |
|    hex | `CONFIG_BUILD_GAP_FILL_PATTERN`                   |                      0xFF | default  | [zephyr/Kconfig.zephyr:760](<../../zephyr/Kconfig.zephyr#L760>)                                                                                               |
|   bool | `CONFIG_BUILD_OUTPUT_BIN`                         |                         y | default  | [zephyr/Kconfig.zephyr:783](<../../zephyr/Kconfig.zephyr#L783>)                                                                                               |
|   bool | `CONFIG_BUILD_OUTPUT_STRIP_PATHS`                 |                         y | default  | [zephyr/Kconfig.zephyr:989](<../../zephyr/Kconfig.zephyr#L989>)                                                                                               |
|   bool | `CONFIG_CBPRINTF_COMPLETE`                        |                         y | default  | [zephyr/lib/os/Kconfig.cbprintf:6](<../../zephyr/lib/os/Kconfig.cbprintf#L6>)                                                                                 |
|   bool | `CONFIG_CBPRINTF_CONVERT_CHECK_PTR`               |                         y | default  | [zephyr/lib/os/Kconfig.cbprintf:170](<../../zephyr/lib/os/Kconfig.cbprintf#L170>)                                                                             |
|   bool | `CONFIG_CBPRINTF_FULL_INTEGRAL`                   |                         y | default  | [zephyr/lib/os/Kconfig.cbprintf:29](<../../zephyr/lib/os/Kconfig.cbprintf#L29>)                                                                               |
|   bool | `CONFIG_CHECK_INIT_PRIORITIES`                    |                         y | default  | [zephyr/Kconfig.zephyr:1003](<../../zephyr/Kconfig.zephyr#L1003>)                                                                                             |
|    int | `CONFIG_CLOCK_CONTROL_ESP32_RTC_CLK_CAL_CYCLES`   |                      1024 | default  | [zephyr/drivers/clock\_control/Kconfig.esp32:65](<../../zephyr/drivers/clock_control/Kconfig.esp32#L65>)                                                      |
|   bool | `CONFIG_CLOCK_CONTROL_ESP32_RTC_CLK_SRC_INT_RC`   |                         y | default  | [zephyr/drivers/clock\_control/Kconfig.esp32:28](<../../zephyr/drivers/clock_control/Kconfig.esp32#L28>)                                                      |
|    int | `CONFIG_CLOCK_CONTROL_ESP32_RTC_XTAL_CAL_RETRY`   |                         3 | default  | [zephyr/drivers/clock\_control/Kconfig.esp32:97](<../../zephyr/drivers/clock_control/Kconfig.esp32#L97>)                                                      |
|   bool | `CONFIG_CLOCK_CONTROL_ESP32`                      |                         y | default  | [zephyr/drivers/clock\_control/Kconfig.esp32:9](<../../zephyr/drivers/clock_control/Kconfig.esp32#L9>)                                                        |
|    int | `CONFIG_CLOCK_CONTROL_INIT_PRIORITY`              |                        30 | default  | [zephyr/drivers/clock\_control/Kconfig:30](<../../zephyr/drivers/clock_control/Kconfig#L30>)                                                                  |
|   bool | `CONFIG_CLOCK_CONTROL_NRF_ONOFF`                  |                         y | default  | [zephyr/drivers/clock\_control/Kconfig.nrf:15](<../../zephyr/drivers/clock_control/Kconfig.nrf#L15>)                                                          |
|   bool | `CONFIG_CLOCK_CONTROL`                            |                         y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                              |
|   bool | `CONFIG_COMMON_LIBC_CALLOC`                       |                         y | default  | [zephyr/lib/libc/common/Kconfig:88](<../../zephyr/lib/libc/common/Kconfig#L88>)                                                                               |
|    int | `CONFIG_COMMON_LIBC_MALLOC_ARENA_SIZE`            |                        -1 | default  | [zephyr/lib/libc/common/Kconfig:64](<../../zephyr/lib/libc/common/Kconfig#L64>)                                                                               |
|   bool | `CONFIG_COMMON_LIBC_MALLOC`                       |                         y | implied  | `PICOLIBC && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>`                                                                                              |
|   bool | `CONFIG_COMMON_LIBC_REALLOCARRAY`                 |                         y | default  | [zephyr/lib/libc/common/Kconfig:97](<../../zephyr/lib/libc/common/Kconfig#L97>)                                                                               |
|   bool | `CONFIG_COMPILER_CODEGEN_VLIW_AUTO`               |                         y | default  | [zephyr/Kconfig.zephyr:636](<../../zephyr/Kconfig.zephyr#L636>)                                                                                               |
|   bool | `CONFIG_COMPILER_COLOR_DIAGNOSTICS`               |                         y | default  | [zephyr/Kconfig.zephyr:557](<../../zephyr/Kconfig.zephyr#L557>)                                                                                               |
|   bool | `CONFIG_COMPILER_TRACK_MACRO_EXPANSION`           |                         y | default  | [zephyr/Kconfig.zephyr:549](<../../zephyr/Kconfig.zephyr#L549>)                                                                                               |
|    int | `CONFIG_CONSOLE_INIT_PRIORITY`                    |                        60 | default  | [zephyr/drivers/console/Kconfig:37](<../../zephyr/drivers/console/Kconfig#L37>)                                                                               |
|    int | `CONFIG_CONSOLE_INPUT_MAX_LINE_LEN`               |                       128 | default  | [zephyr/drivers/console/Kconfig:16](<../../zephyr/drivers/console/Kconfig#L16>)                                                                               |
|   bool | `CONFIG_CONSOLE`                                  |                         y | assigned | [zephyr/boards/espressif/esp32\_devkitc/esp32\_devkitc\_procpu\_defconfig:4](<../../zephyr/boards/espressif/esp32_devkitc/esp32_devkitc_procpu_defconfig#L4>) |
| string | `CONFIG_COVERAGE_DUMP_PATH_EXCLUDE`               |                        "" | default  | [zephyr/subsys/testsuite/Kconfig.coverage:96](<../../zephyr/subsys/testsuite/Kconfig.coverage#L96>)                                                           |
|   bool | `CONFIG_DYNAMIC_INTERRUPTS`                       |                         y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                              |
|   bool | `CONFIG_EARLY_CONSOLE`                            |                         y | default  | [zephyr/subsys/debug/Kconfig:173](<../../zephyr/subsys/debug/Kconfig#L173>)                                                                                   |
|   bool | `CONFIG_ENFORCE_ZEPHYR_STDINT`                    |                         y | default  | [zephyr/Kconfig.zephyr:1071](<../../zephyr/Kconfig.zephyr#L1071>)                                                                                             |
|   bool | `CONFIG_ERRNO`                                    |                         y | default  | [zephyr/lib/libc/common/Kconfig:132](<../../zephyr/lib/libc/common/Kconfig#L132>)                                                                             |
|    hex | `CONFIG_ESP32_BT_RESERVE_DRAM`                    |                         0 | default  | [zephyr/soc/espressif/esp32/Kconfig:26](<../../zephyr/soc/espressif/esp32/Kconfig#L26>)                                                                       |
|    int | `CONFIG_ESP32_DEEP_SLEEP_WAKEUP_DELAY`            |                      2000 | default  | [zephyr/soc/espressif/esp32/Kconfig:38](<../../zephyr/soc/espressif/esp32/Kconfig#L38>)                                                                       |
|   bool | `CONFIG_ESP32_REGION_1_NOINIT`                    |                         y | default  | [zephyr/soc/espressif/esp32/Kconfig:30](<../../zephyr/soc/espressif/esp32/Kconfig#L30>)                                                                       |
|    int | `CONFIG_ESP32_SLEEP_WAIT_FLASH_READY_EXTRA_DELAY` |                      2000 | default  | [zephyr/soc/espressif/common/Kconfig.flash:147](<../../zephyr/soc/espressif/common/Kconfig.flash#L147>)                                                       |
|    int | `CONFIG_ESP32_TIMER_TASK_PRIO`                    |                         3 | default  | [zephyr/soc/espressif/common/Kconfig:41](<../../zephyr/soc/espressif/common/Kconfig#L41>)                                                                     |
|    int | `CONFIG_ESP32_TIMER_TASK_STACK_SIZE`              |                      1536 | default  | [zephyr/soc/espressif/common/Kconfig:32](<../../zephyr/soc/espressif/common/Kconfig#L32>)                                                                     |
|   bool | `CONFIG_ESP32_UNIVERSAL_MAC_ADDRESSES_FOUR`       |                         y | default  | [zephyr/soc/espressif/esp32/Kconfig.mac:8](<../../zephyr/soc/espressif/esp32/Kconfig.mac#L8>)                                                                 |
|   bool | `CONFIG_ESPTOOLPY_AFTER_RESET`                    |                         y | default  | [zephyr/soc/espressif/common/Kconfig.esptool:231](<../../zephyr/soc/espressif/common/Kconfig.esptool#L231>)                                                   |
|   bool | `CONFIG_ESPTOOLPY_BEFORE_RESET`                   |                         y | default  | [zephyr/soc/espressif/common/Kconfig.esptool:208](<../../zephyr/soc/espressif/common/Kconfig.esptool#L208>)                                                   |
|   bool | `CONFIG_ESPTOOLPY_FLASHFREQ_40M`                  |                         y | default  | [zephyr/soc/espressif/common/Kconfig.esptool:93](<../../zephyr/soc/espressif/common/Kconfig.esptool#L93>)                                                     |
|   bool | `CONFIG_ESPTOOLPY_FLASHMODE_DIO`                  |                         y | default  | [zephyr/soc/espressif/common/Kconfig.esptool:37](<../../zephyr/soc/espressif/common/Kconfig.esptool#L37>)                                                     |
|   bool | `CONFIG_ESPTOOLPY_FLASHSIZE_2MB`                  |                         y | default  | [zephyr/soc/espressif/common/Kconfig.esptool:154](<../../zephyr/soc/espressif/common/Kconfig.esptool#L154>)                                                   |
|   bool | `CONFIG_ESPTOOLPY_FLASH_SAMPLE_MODE_STR`          |                         y | default  | [zephyr/soc/espressif/common/Kconfig.esptool:68](<../../zephyr/soc/espressif/common/Kconfig.esptool#L68>)                                                     |
|    int | `CONFIG_ESP_HAL_EARLY_LOG_LEVEL`                  |                         3 | default  | [zephyr/modules/Kconfig.esp32:22](<../../zephyr/modules/Kconfig.esp32#L22>)                                                                                   |
|   bool | `CONFIG_ESP_SIMPLE_BOOT`                          |                         y | default  | [zephyr/soc/espressif/common/Kconfig:23](<../../zephyr/soc/espressif/common/Kconfig#L23>)                                                                     |
|   bool | `CONFIG_ESP_SLEEP_FLASH_LEAKAGE_WORKAROUND`       |                         y | default  | [modules/hal/espressif/zephyr/Kconfig:335](<../../modules/hal/espressif/zephyr/Kconfig#L335>)                                                                 |
|   bool | `CONFIG_EXCEPTION_DEBUG`                          |                         y | default  | [zephyr/arch/Kconfig:793](<../../zephyr/arch/Kconfig#L793>)                                                                                                   |
|   bool | `CONFIG_EXCEPTION_DUMP`                           |                         y | default  | [zephyr/arch/common/Kconfig:43](<../../zephyr/arch/common/Kconfig#L43>)                                                                                       |
|   bool | `CONFIG_FLASH_FILL_GENERIC_IMPLEMENTATION`        |                         y | default  | [zephyr/drivers/flash/Kconfig:72](<../../zephyr/drivers/flash/Kconfig#L72>)                                                                                   |
|    hex | `CONFIG_FLASH_LOAD_OFFSET`                        |                         0 | default  | [zephyr/Kconfig.zephyr:136](<../../zephyr/Kconfig.zephyr#L136>)                                                                                               |
|    hex | `CONFIG_FLASH_LOAD_SIZE`                          |                         0 | default  | [zephyr/Kconfig.zephyr:149](<../../zephyr/Kconfig.zephyr#L149>)                                                                                               |
|   bool | `CONFIG_FORTIFY_SOURCE_COMPILE_TIME`              |                         y | default  | [zephyr/Kconfig.zephyr:564](<../../zephyr/Kconfig.zephyr#L564>)                                                                                               |
|   bool | `CONFIG_GEN_ISR_TABLES`                           |                         y | default  | [zephyr/soc/espressif/common/Kconfig.defconfig:80](<../../zephyr/soc/espressif/common/Kconfig.defconfig#L80>)                                                 |
|   bool | `CONFIG_GEN_SW_ISR_TABLE_ARRAY`                   |                         y | default  | [zephyr/arch/Kconfig:711](<../../zephyr/arch/Kconfig#L711>)                                                                                                   |
|   bool | `CONFIG_GEN_SW_ISR_TABLE`                         |                         y | default  | [zephyr/arch/Kconfig:700](<../../zephyr/arch/Kconfig#L700>)                                                                                                   |
|   bool | `CONFIG_GETOPT`                                   |                         y | selected | `POSIX_C_LIB_EXT`                                                                                                                                             |
|   bool | `CONFIG_GPIO_ESP32`                               |                         y | selected | `UART_ESP32 && DT_HAS_ESPRESSIF_ESP32_UART_ENABLED && SERIAL`                                                                                                 |
|    int | `CONFIG_GPIO_INIT_PRIORITY`                       |                        40 | default  | [zephyr/drivers/gpio/Kconfig:50](<../../zephyr/drivers/gpio/Kconfig#L50>)                                                                                     |
|   bool | `CONFIG_GPIO`                                     |                         y | assigned | [zephyr/boards/espressif/esp32\_devkitc/esp32\_devkitc\_procpu\_defconfig:8](<../../zephyr/boards/espressif/esp32_devkitc/esp32_devkitc_procpu_defconfig#L8>) |
|    int | `CONFIG_HEAP_MEM_POOL_ADD_SIZE_ZBUS`              |                         0 | default  | [zephyr/subsys/zbus/Kconfig:152](<../../zephyr/subsys/zbus/Kconfig#L152>)                                                                                     |
|    int | `CONFIG_HEAP_MEM_POOL_SIZE`                       |                         0 | default  | [zephyr/kernel/Kconfig:683](<../../zephyr/kernel/Kconfig#L683>)                                                                                               |
|    int | `CONFIG_IDLE_STACK_SIZE`                          |                      1024 | default  | [zephyr/kernel/Kconfig:155](<../../zephyr/kernel/Kconfig#L155>)                                                                                               |
|   bool | `CONFIG_INTC_ESP32`                               |                         y | default  | [zephyr/drivers/interrupt\_controller/Kconfig.esp32:8](<../../zephyr/drivers/interrupt_controller/Kconfig.esp32#L8>)                                          |
|    int | `CONFIG_INTC_INIT_PRIORITY`                       |                        40 | default  | [zephyr/drivers/interrupt\_controller/Kconfig:45](<../../zephyr/drivers/interrupt_controller/Kconfig#L45>)                                                    |
|    int | `CONFIG_ISR_STACK_SIZE`                           |                      2048 | default  | [zephyr/kernel/Kconfig:168](<../../zephyr/kernel/Kconfig#L168>)                                                                                               |
| string | `CONFIG_KERNEL_BIN_NAME`                          |                  "zephyr" | default  | [zephyr/Kconfig.zephyr:691](<../../zephyr/Kconfig.zephyr#L691>)                                                                                               |
| string | `CONFIG_KERNEL_ENTRY`                             |               "\_\_start" | default  | [zephyr/Kconfig.zephyr:244](<../../zephyr/Kconfig.zephyr#L244>)                                                                                               |
|    int | `CONFIG_KERNEL_INIT_PRIORITY_DEFAULT`             |                        40 | default  | [zephyr/kernel/Kconfig.device:66](<../../zephyr/kernel/Kconfig.device#L66>)                                                                                   |
|    int | `CONFIG_KERNEL_INIT_PRIORITY_DEVICE`              |                        50 | default  | [zephyr/kernel/Kconfig.device:72](<../../zephyr/kernel/Kconfig.device#L72>)                                                                                   |
|    int | `CONFIG_KERNEL_INIT_PRIORITY_LIBC`                |                        35 | default  | [zephyr/kernel/Kconfig.device:58](<../../zephyr/kernel/Kconfig.device#L58>)                                                                                   |
|    int | `CONFIG_KERNEL_INIT_PRIORITY_OBJECTS`             |                        30 | default  | [zephyr/kernel/Kconfig.device:50](<../../zephyr/kernel/Kconfig.device#L50>)                                                                                   |
|   bool | `CONFIG_KERNEL_MEM_POOL`                          |                         y | default  | [zephyr/kernel/Kconfig:673](<../../zephyr/kernel/Kconfig#L673>)                                                                                               |
|   bool | `CONFIG_LD_LINKER_TEMPLATE`                       |                         y | default  | [zephyr/Kconfig.zephyr:200](<../../zephyr/Kconfig.zephyr#L200>)                                                                                               |
|   bool | `CONFIG_LIBGCC_RTLIB`                             |                         y | default  | [zephyr/lib/runtime/Kconfig:13](<../../zephyr/lib/runtime/Kconfig#L13>)                                                                                       |
|   bool | `CONFIG_LINKER_ORPHAN_SECTION_WARN`               |                         y | default  | [zephyr/Kconfig.zephyr:62](<../../zephyr/Kconfig.zephyr#L62>)                                                                                                 |
|   bool | `CONFIG_LINKER_SORT_BY_ALIGNMENT`                 |                         y | default  | [zephyr/Kconfig.zephyr:250](<../../zephyr/Kconfig.zephyr#L250>)                                                                                               |
|   bool | `CONFIG_LINKER_USE_RELAX`                         |                         y | default  | [zephyr/Kconfig.zephyr:330](<../../zephyr/Kconfig.zephyr#L330>)                                                                                               |
|    int | `CONFIG_MAIN_STACK_SIZE`                          |                      2048 | default  | [zephyr/soc/espressif/esp32/Kconfig.defconfig:10](<../../zephyr/soc/espressif/esp32/Kconfig.defconfig#L10>)                                                   |
|    int | `CONFIG_MAIN_THREAD_PRIORITY`                     |                         0 | default  | [zephyr/kernel/Kconfig:72](<../../zephyr/kernel/Kconfig#L72>)                                                                                                 |
|    int | `CONFIG_MP_MAX_NUM_CPUS`                          |                         1 | default  | [zephyr/kernel/smp/Kconfig:15](<../../zephyr/kernel/smp/Kconfig#L15>)                                                                                         |
|   bool | `CONFIG_NODE_PAYLOAD_CELSIUS`                     |                         y | default  | [node/lib/payload/Kconfig:18](<../../node/lib/payload/Kconfig#L18>)                                                                                           |
|    int | `CONFIG_NODE_PAYLOAD_DECIMALS`                    |                         2 | default  | [node/lib/payload/Kconfig:12](<../../node/lib/payload/Kconfig#L12>)                                                                                           |
|   bool | `CONFIG_NODE_PAYLOAD`                             |                         y | assigned | [node/app/prj.conf:2](<../../node/app/prj.conf#L2>)                                                                                                           |
|    int | `CONFIG_NODE_PERIOD_MS`                           |                      1000 | default  | [node/lib/uplink/Kconfig:11](<../../node/lib/uplink/Kconfig#L11>)                                                                                             |
|   bool | `CONFIG_NODE_UPLINK`                              |                         y | assigned | [node/app/prj.conf:4](<../../node/app/prj.conf#L4>)                                                                                                           |
|   bool | `CONFIG_NOTIFY`                                   |                         y | selected | `ONOFF`                                                                                                                                                       |
|    int | `CONFIG_NUM_COOP_PRIORITIES`                      |                        16 | default  | [zephyr/kernel/Kconfig:29](<../../zephyr/kernel/Kconfig#L29>)                                                                                                 |
|    int | `CONFIG_NUM_MBOX_ASYNC_MSGS`                      |                        10 | default  | [zephyr/kernel/Kconfig:651](<../../zephyr/kernel/Kconfig#L651>)                                                                                               |
|    int | `CONFIG_NUM_METAIRQ_PRIORITIES`                   |                         0 | default  | [zephyr/kernel/Kconfig:112](<../../zephyr/kernel/Kconfig#L112>)                                                                                               |
|    int | `CONFIG_NUM_PREEMPT_PRIORITIES`                   |                        15 | default  | [zephyr/kernel/Kconfig:54](<../../zephyr/kernel/Kconfig#L54>)                                                                                                 |
|   bool | `CONFIG_ONOFF`                                    |                         y | selected | `CLOCK_CONTROL_NRF_ONOFF && CLOCK_CONTROL`                                                                                                                    |
|   bool | `CONFIG_OUTPUT_PRINT_MEMORY_USAGE`                |                         y | default  | [zephyr/Kconfig.zephyr:739](<../../zephyr/Kconfig.zephyr#L739>)                                                                                               |
|   bool | `CONFIG_OUTPUT_STAT`                              |                         y | default  | [zephyr/Kconfig.zephyr:697](<../../zephyr/Kconfig.zephyr#L697>)                                                                                               |
|   bool | `CONFIG_PICOLIBC_IO_LONG_LONG`                    |                         y | default  | [zephyr/lib/libc/picolibc/Kconfig:35](<../../zephyr/lib/libc/picolibc/Kconfig#L35>)                                                                           |
|   bool | `CONFIG_PICOLIBC_USE_TOOLCHAIN`                   |                         y | default  | [zephyr/lib/libc/picolibc/Kconfig:9](<../../zephyr/lib/libc/picolibc/Kconfig#L9>)                                                                             |
|   bool | `CONFIG_PICOLIBC`                                 |                         y | default  | [zephyr/lib/libc/Kconfig:81](<../../zephyr/lib/libc/Kconfig#L81>)                                                                                             |
|   bool | `CONFIG_PINCTRL_ESP32`                            |                         y | default  | [zephyr/drivers/pinctrl/Kconfig.esp32:6](<../../zephyr/drivers/pinctrl/Kconfig.esp32#L6>)                                                                     |
|   bool | `CONFIG_PINCTRL`                                  |                         y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                              |
|   bool | `CONFIG_POSIX_AEP_CHOICE_ZEPHYR`                  |                         y | default  | [zephyr/subsys/portability/posix/Kconfig.profile:23](<../../zephyr/subsys/portability/posix/Kconfig.profile#L23>)                                             |
|   bool | `CONFIG_POSIX_C_LANG_SUPPORT_R`                   |                         y | selected | `POSIX_AEP_CHOICE_ZEPHYR && <choice POSIX_AEP_CHOICE>`                                                                                                        |
|   bool | `CONFIG_POSIX_C_LIB_EXT`                          |                         y | selected | `POSIX_AEP_CHOICE_ZEPHYR && <choice POSIX_AEP_CHOICE>`                                                                                                        |
|   bool | `CONFIG_PRINTK`                                   |                         y | selected | `BOOT_BANNER`                                                                                                                                                 |
|    int | `CONFIG_PRIORITY_CEILING`                         |                      -128 | default  | [zephyr/kernel/Kconfig:101](<../../zephyr/kernel/Kconfig#L101>)                                                                                               |
|    hex | `CONFIG_ROM_END_OFFSET`                           |                         0 | default  | [zephyr/Kconfig.zephyr:185](<../../zephyr/Kconfig.zephyr#L185>)                                                                                               |
|    hex | `CONFIG_ROM_START_OFFSET`                         |                         0 | default  | [zephyr/Kconfig.zephyr:169](<../../zephyr/Kconfig.zephyr#L169>)                                                                                               |
|   bool | `CONFIG_RUNTIME_ERROR_CHECKS`                     |                         y | default  | [zephyr/Kconfig.zephyr:667](<../../zephyr/Kconfig.zephyr#L667>)                                                                                               |
|   bool | `CONFIG_SCHED_SIMPLE`                             |                         y | default  | [zephyr/kernel/Kconfig:273](<../../zephyr/kernel/Kconfig#L273>)                                                                                               |
|    int | `CONFIG_SERIAL_INIT_PRIORITY`                     |                        50 | default  | [zephyr/drivers/serial/Kconfig:36](<../../zephyr/drivers/serial/Kconfig#L36>)                                                                                 |
|   bool | `CONFIG_SERIAL`                                   |                         y | assigned | [zephyr/boards/espressif/esp32\_devkitc/esp32\_devkitc\_procpu\_defconfig:5](<../../zephyr/boards/espressif/esp32_devkitc/esp32_devkitc_procpu_defconfig#L5>) |
|   bool | `CONFIG_SIZE_OPTIMIZATIONS`                       |                         y | default  | [zephyr/Kconfig.zephyr:463](<../../zephyr/Kconfig.zephyr#L463>)                                                                                               |
|   bool | `CONFIG_SPI_FLASH_ROM_DRIVER_PATCH`               |                         y | default  | [zephyr/soc/espressif/common/Kconfig.flash:78](<../../zephyr/soc/espressif/common/Kconfig.flash#L78>)                                                         |
|   bool | `CONFIG_SPI_FLASH_SUPPORT_GD_CHIP`                |                         y | default  | [zephyr/soc/espressif/common/Kconfig.flash:32](<../../zephyr/soc/espressif/common/Kconfig.flash#L32>)                                                         |
|   bool | `CONFIG_SPI_FLASH_SUPPORT_ISSI_CHIP`              |                         y | default  | [zephyr/soc/espressif/common/Kconfig.flash:16](<../../zephyr/soc/espressif/common/Kconfig.flash#L16>)                                                         |
|   bool | `CONFIG_SPI_FLASH_SUPPORT_MXIC_CHIP`              |                         y | default  | [zephyr/soc/espressif/common/Kconfig.flash:24](<../../zephyr/soc/espressif/common/Kconfig.flash#L24>)                                                         |
|   bool | `CONFIG_SPI_FLASH_SUPPORT_WINBOND_CHIP`           |                         y | default  | [zephyr/soc/espressif/common/Kconfig.flash:45](<../../zephyr/soc/espressif/common/Kconfig.flash#L45>)                                                         |
|    hex | `CONFIG_SRAM_BASE_ADDRESS`                        |                0x3ffe0000 | default  | [zephyr/arch/Kconfig:319](<../../zephyr/arch/Kconfig#L319>)                                                                                                   |
|    int | `CONFIG_SRAM_SIZE`                                |                       128 | default  | [zephyr/arch/Kconfig:310](<../../zephyr/arch/Kconfig#L310>)                                                                                                   |
|   bool | `CONFIG_SRAM_SW_ISR_TABLE`                        |                         y | selected | `DYNAMIC_INTERRUPTS && !GEN_SW_ISR_TABLE_SWITCH`                                                                                                              |
|   bool | `CONFIG_STDOUT_CONSOLE`                           |                         y | default  | [zephyr/lib/libc/Kconfig:173](<../../zephyr/lib/libc/Kconfig#L173>)                                                                                           |
|   bool | `CONFIG_STD_C17`                                  |                         y | default  | [zephyr/Kconfig.zephyr:384](<../../zephyr/Kconfig.zephyr#L384>)                                                                                               |
|    int | `CONFIG_SYSTEM_CLOCK_INIT_PRIORITY`               |                         0 | default  | [zephyr/drivers/timer/Kconfig:60](<../../zephyr/drivers/timer/Kconfig#L60>)                                                                                   |
|    int | `CONFIG_SYSTEM_WORKQUEUE_PRIORITY`                |                        -1 | default  | [zephyr/kernel/Kconfig:539](<../../zephyr/kernel/Kconfig#L539>)                                                                                               |
|    int | `CONFIG_SYSTEM_WORKQUEUE_STACK_SIZE`              |                      1024 | default  | [zephyr/kernel/Kconfig:533](<../../zephyr/kernel/Kconfig#L533>)                                                                                               |
|    int | `CONFIG_SYSTEM_WORKQUEUE_WORK_TIMEOUT_MS`         |                         0 | default  | [zephyr/kernel/Kconfig:557](<../../zephyr/kernel/Kconfig#L557>)                                                                                               |
|   bool | `CONFIG_SYS_CLOCK_EXISTS`                         |                         y | default  | [zephyr/kernel/Kconfig:769](<../../zephyr/kernel/Kconfig#L769>)                                                                                               |
|    int | `CONFIG_SYS_CLOCK_HW_CYCLES_PER_SEC`              |                 240000000 | default  | [zephyr/soc/espressif/common/Kconfig.defconfig:92](<../../zephyr/soc/espressif/common/Kconfig.defconfig#L92>)                                                 |
|    int | `CONFIG_SYS_CLOCK_MAX_TIMEOUT_DAYS`               |                       365 | default  | [zephyr/kernel/Kconfig:902](<../../zephyr/kernel/Kconfig#L902>)                                                                                               |
|    int | `CONFIG_SYS_CLOCK_TICKS_PER_SEC`                  |                     10000 | default  | [zephyr/kernel/Kconfig:731](<../../zephyr/kernel/Kconfig#L731>)                                                                                               |
|    int | `CONFIG_SYS_HEAP_ALLOC_LOOPS`                     |                         3 | default  | [zephyr/lib/heap/Kconfig:36](<../../zephyr/lib/heap/Kconfig#L36>)                                                                                             |
|    int | `CONFIG_SYS_HEAP_ARRAY_SIZE`                      |                         0 | default  | [zephyr/lib/heap/Kconfig:57](<../../zephyr/lib/heap/Kconfig#L57>)                                                                                             |
|   bool | `CONFIG_SYS_HEAP_HARDENING_BASIC`                 |                         y | default  | [zephyr/lib/heap/Kconfig:84](<../../zephyr/lib/heap/Kconfig#L84>)                                                                                             |
|   bool | `CONFIG_SYS_HEAP_SMALL_ONLY`                      |                         y | default  | [zephyr/lib/heap/Kconfig:330](<../../zephyr/lib/heap/Kconfig#L330>)                                                                                           |
|   bool | `CONFIG_THREAD_STACK_INFO`                        |                         y | selected | `XTENSA`                                                                                                                                                      |
|   bool | `CONFIG_TICKLESS_KERNEL`                          |                         y | default  | [zephyr/kernel/Kconfig:1107](<../../zephyr/kernel/Kconfig#L1107>)                                                                                             |
|   bool | `CONFIG_TIMEOUT_64BIT`                            |                         y | default  | [zephyr/kernel/Kconfig:779](<../../zephyr/kernel/Kconfig#L779>)                                                                                               |
|   bool | `CONFIG_TIMEOUT_BACKEND_DLIST`                    |                         y | default  | [zephyr/kernel/Kconfig:790](<../../zephyr/kernel/Kconfig#L790>)                                                                                               |
|    int | `CONFIG_TIMER_RANDOM_INITIAL_STATE`               |                 123456789 | default  | [zephyr/subsys/random/Kconfig:34](<../../zephyr/subsys/random/Kconfig#L34>)                                                                                   |
|    int | `CONFIG_TIMESLICE_PRIORITY`                       |                         0 | default  | [zephyr/kernel/Kconfig:602](<../../zephyr/kernel/Kconfig#L602>)                                                                                               |
|    int | `CONFIG_TIMESLICE_SIZE`                           |                        20 | default  | [zephyr/kernel/Kconfig:591](<../../zephyr/kernel/Kconfig#L591>)                                                                                               |
|   bool | `CONFIG_TIMESLICING`                              |                         y | default  | [zephyr/kernel/Kconfig:583](<../../zephyr/kernel/Kconfig#L583>)                                                                                               |
|   bool | `CONFIG_TIMEUTIL_APPLY_SKEW`                      |                         y | default  | [zephyr/lib/utils/Kconfig:132](<../../zephyr/lib/utils/Kconfig#L132>)                                                                                         |
|   bool | `CONFIG_UART_CONSOLE`                             |                         y | assigned | [zephyr/boards/espressif/esp32\_devkitc/esp32\_devkitc\_procpu\_defconfig:6](<../../zephyr/boards/espressif/esp32_devkitc/esp32_devkitc_procpu_defconfig#L6>) |
|    hex | `CONFIG_UART_ESP32_RX_FIFO_THRESH`                |                      0x16 | default  | [zephyr/drivers/serial/Kconfig.esp32:44](<../../zephyr/drivers/serial/Kconfig.esp32#L44>)                                                                     |
|    hex | `CONFIG_UART_ESP32_TX_FIFO_THRESH`                |                       0x1 | default  | [zephyr/drivers/serial/Kconfig.esp32:36](<../../zephyr/drivers/serial/Kconfig.esp32#L36>)                                                                     |
|   bool | `CONFIG_UART_ESP32`                               |                         y | default  | [zephyr/drivers/serial/Kconfig.esp32:6](<../../zephyr/drivers/serial/Kconfig.esp32#L6>)                                                                       |
|   bool | `CONFIG_UART_USE_RUNTIME_CONFIGURE`               |                         y | default  | [zephyr/drivers/serial/Kconfig:59](<../../zephyr/drivers/serial/Kconfig#L59>)                                                                                 |
|   bool | `CONFIG_USE_SWITCH`                               |                         y | selected | `XTENSA`                                                                                                                                                      |
|   bool | `CONFIG_WAITQ_SIMPLE`                             |                         y | default  | [zephyr/kernel/Kconfig:325](<../../zephyr/kernel/Kconfig#L325>)                                                                                               |
|   bool | `CONFIG_WARN_DEPRECATED`                          |                         y | default  | [zephyr/Kconfig.zephyr:1035](<../../zephyr/Kconfig.zephyr#L1035>)                                                                                             |
|   bool | `CONFIG_WORD_GRANULAR_ACCESS`                     |                         y | selected | `ARCH_HAS_WORD_GRANULAR_ACCESS_INSTR_MEM`                                                                                                                     |
|    int | `CONFIG_XTENSA_CCOUNT_HZ`                         |                 240000000 | default  | [zephyr/soc/espressif/common/Kconfig.defconfig:95](<../../zephyr/soc/espressif/common/Kconfig.defconfig#L95>)                                                 |
|   bool | `CONFIG_XTENSA_ENABLE_BACKTRACE`                  |                         y | implied  | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                              |
|    int | `CONFIG_XTENSA_TIMER_ID`                          |                         0 | default  | [zephyr/drivers/timer/Kconfig.xtensa:19](<../../zephyr/drivers/timer/Kconfig.xtensa#L19>)                                                                     |
|   bool | `CONFIG_XTENSA_TIMER_LPM_TIMER_NONE`              |                         y | default  | [zephyr/drivers/timer/Kconfig.xtensa:32](<../../zephyr/drivers/timer/Kconfig.xtensa#L32>)                                                                     |
|   bool | `CONFIG_XTENSA_TIMER`                             |                         y | default  | [zephyr/drivers/timer/Kconfig.xtensa:10](<../../zephyr/drivers/timer/Kconfig.xtensa#L10>)                                                                     |
|    int | `CONFIG_ZBUS_CHANNELS_SYS_INIT_PRIORITY`          |                         5 | default  | [zephyr/subsys/zbus/Kconfig:17](<../../zephyr/subsys/zbus/Kconfig#L17>)                                                                                       |
|   bool | `CONFIG_ZBUS_PREFER_DYNAMIC_ALLOCATION`           |                         y | default  | [zephyr/subsys/zbus/Kconfig:14](<../../zephyr/subsys/zbus/Kconfig#L14>)                                                                                       |
|   bool | `CONFIG_ZBUS_PRIORITY_BOOST`                      |                         y | default  | [zephyr/subsys/zbus/Kconfig:121](<../../zephyr/subsys/zbus/Kconfig#L121>)                                                                                     |
|   bool | `CONFIG_ZBUS`                                     |                         y | assigned | [node/app/prj.conf:3](<../../node/app/prj.conf#L3>)                                                                                                           |

## Invisible symbols

|   Type | Name                                                         |                         Value |  Source  | Location                                                                                                                                                                   |
|-------:|:-------------------------------------------------------------|------------------------------:|:--------:|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|   bool | `CONFIG_ARCH_HAS_CODE_DATA_RELOCATION` (h)                   |                             y | selected | `XTENSA`                                                                                                                                                                   |
|   bool | `CONFIG_ARCH_HAS_CPU_IDLE_HOOKS` (h)                         |                             y | selected | `XTENSA`                                                                                                                                                                   |
|   bool | `CONFIG_ARCH_HAS_DIRECTED_IPIS` (h)                          |                             y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                                           |
|   bool | `CONFIG_ARCH_HAS_GDBSTUB` (h)                                |                             y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                                           |
|   bool | `CONFIG_ARCH_HAS_IRQ_OFFLOAD_NESTED` (h)                     |                             y | selected | `XTENSA`                                                                                                                                                                   |
|   bool | `CONFIG_ARCH_HAS_SEMIHOST` (h)                               |                             y | selected | `XTENSA`                                                                                                                                                                   |
|   bool | `CONFIG_ARCH_HAS_TIMING_FUNCTIONS` (h)                       |                             y | selected | `XTENSA`                                                                                                                                                                   |
|   bool | `CONFIG_ARCH_IS_SET` (h)                                     |                             y | selected | `XTENSA`                                                                                                                                                                   |
|   bool | `CONFIG_ARCH_SUPPORTS_COREDUMP_STACK_PTR` (h)                |                             y | selected | `XTENSA && !SMP`                                                                                                                                                           |
|   bool | `CONFIG_ARCH_SUPPORTS_COREDUMP` (h)                          |                             y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                                           |
| string | `CONFIG_ARCH` (h)                                            |                      "xtensa" | default  | [zephyr/arch/xtensa/Kconfig:10](<../../zephyr/arch/xtensa/Kconfig#L10>)                                                                                                    |
|    int | `CONFIG_ASSERT_MODULE_DEFAULT_LEVEL` (h)                     |                             0 | default  | [zephyr/subsys/debug/zassert/Kconfig:137](<../../zephyr/subsys/debug/zassert/Kconfig#L137>)                                                                                |
|   bool | `CONFIG_ATOMIC_OPERATIONS_BUILTIN` (h)                       |                             y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                                           |
|   bool | `CONFIG_BOARD_ESP32_DEVKITC_ESP32_PROCPU` (h)                |                             y | default  | [zephyr/boards/Kconfig.v2:14](<../../zephyr/boards/Kconfig.v2#L14>)                                                                                                        |
|   bool | `CONFIG_BOARD_ESP32_DEVKITC` (h)                             |                             y | default  | [zephyr/boards/Kconfig.v2:9](<../../zephyr/boards/Kconfig.v2#L9>)                                                                                                          |
| string | `CONFIG_BOARD_QUALIFIERS` (h)                                |                "esp32/procpu" | default  | [zephyr/boards/Kconfig.v2:20](<../../zephyr/boards/Kconfig.v2#L20>)                                                                                                        |
| string | `CONFIG_BOARD_REVISION` (h)                                  |                            "" | default  | [zephyr/boards/Kconfig:14](<../../zephyr/boards/Kconfig#L14>)                                                                                                              |
| string | `CONFIG_BOARD_TARGET` (h)                                    | "esp32\_devkitc/esp32/procpu" | default  | [zephyr/boards/Kconfig:24](<../../zephyr/boards/Kconfig#L24>)                                                                                                              |
| string | `CONFIG_BOARD` (h)                                           |              "esp32\_devkitc" | default  | [zephyr/boards/Kconfig:5](<../../zephyr/boards/Kconfig#L5>)                                                                                                                |
|    int | `CONFIG_BOOTLOADER_CPU_CLK_FREQ_MHZ` (h)                     |                            80 | default  | [modules/hal/espressif/zephyr/Kconfig:92](<../../modules/hal/espressif/zephyr/Kconfig#L92>)                                                                                |
|    int | `CONFIG_BOOTLOADER_LOG_LEVEL` (h)                            |                             3 | default  | [modules/hal/espressif/zephyr/Kconfig:126](<../../modules/hal/espressif/zephyr/Kconfig#L126>)                                                                              |
|    hex | `CONFIG_BOOTLOADER_OFFSET_IN_FLASH` (h)                      |                        0x1000 | default  | [modules/hal/espressif/zephyr/Kconfig:85](<../../modules/hal/espressif/zephyr/Kconfig#L85>)                                                                                |
| string | `CONFIG_BUILD_OUTPUT_UF2_FAMILY_ID` (h)                      |                  "0x1c5f21b0" | default  | [zephyr/soc/espressif/esp32/Kconfig.defconfig:13](<../../zephyr/soc/espressif/esp32/Kconfig.defconfig#L13>)                                                                |
|   bool | `CONFIG_COMMON_LIBC_ABORT` (h)                               |                             y | selected | `PICOLIBC && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>`                                                                                                           |
|   bool | `CONFIG_COMMON_LIBC_TIME` (h)                                |                             y | implied  | `PICOLIBC && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>`                                                                                                           |
|   bool | `CONFIG_CONSOLE_HAS_DRIVER` (h)                              |                             y | selected | `UART_CONSOLE && SERIAL && SERIAL_HAS_DRIVER && CONSOLE`                                                                                                                   |
|   bool | `CONFIG_COOP_ENABLED` (h)                                    |                             y | default  | [zephyr/kernel/Kconfig:78](<../../zephyr/kernel/Kconfig#L78>)                                                                                                              |
|   bool | `CONFIG_CPU_HAS_FPU` (h)                                     |                             y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                                           |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_AES_ENABLED` (h)              |                             y | default  | [Kconfig/Kconfig.dts:3258](<../Kconfig/Kconfig.dts#L3258>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_BT_HCI_ENABLED` (h)           |                             y | default  | [Kconfig/Kconfig.dts:3268](<../Kconfig/Kconfig.dts#L3268>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_CLOCK_ENABLED` (h)            |                             y | default  | [Kconfig/Kconfig.dts:3273](<../Kconfig/Kconfig.dts#L3273>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_FLASH_CONTROLLER_ENABLED` (h) |                             y | default  | [Kconfig/Kconfig.dts:3293](<../Kconfig/Kconfig.dts#L3293>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_GPIO_ENABLED` (h)             |                             y | default  | [Kconfig/Kconfig.dts:3303](<../Kconfig/Kconfig.dts#L3303>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_I2C_ENABLED` (h)              |                             y | default  | [Kconfig/Kconfig.dts:3308](<../Kconfig/Kconfig.dts#L3308>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_INTC_ENABLED` (h)             |                             y | default  | [Kconfig/Kconfig.dts:3323](<../Kconfig/Kconfig.dts#L3323>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_PINCTRL_ENABLED` (h)          |                             y | default  | [Kconfig/Kconfig.dts:3373](<../Kconfig/Kconfig.dts#L3373>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_PSRAM_ENABLED` (h)            |                             y | default  | [Kconfig/Kconfig.dts:3383](<../Kconfig/Kconfig.dts#L3383>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_SDHC_ENABLED` (h)             |                             y | default  | [Kconfig/Kconfig.dts:3403](<../Kconfig/Kconfig.dts#L3403>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_SHA_ENABLED` (h)              |                             y | default  | [Kconfig/Kconfig.dts:3413](<../Kconfig/Kconfig.dts#L3413>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_SPI_ENABLED` (h)              |                             y | default  | [Kconfig/Kconfig.dts:3418](<../Kconfig/Kconfig.dts#L3418>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_TRNG_ENABLED` (h)             |                             y | default  | [Kconfig/Kconfig.dts:3443](<../Kconfig/Kconfig.dts#L3443>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_UART_ENABLED` (h)             |                             y | default  | [Kconfig/Kconfig.dts:3458](<../Kconfig/Kconfig.dts#L3458>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_WATCHDOG_ENABLED` (h)         |                             y | default  | [Kconfig/Kconfig.dts:3478](<../Kconfig/Kconfig.dts#L3478>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_ESP32_WIFI_ENABLED` (h)             |                             y | default  | [Kconfig/Kconfig.dts:3483](<../Kconfig/Kconfig.dts#L3483>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_ESPRESSIF_XTENSA_LX6_ENABLED` (h)             |                             y | default  | [Kconfig/Kconfig.dts:3503](<../Kconfig/Kconfig.dts#L3503>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_GPIO_KEYS_ENABLED` (h)                        |                             y | default  | [Kconfig/Kconfig.dts:3858](<../Kconfig/Kconfig.dts#L3858>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_MMIO_SRAM_ENABLED` (h)                        |                             y | default  | [Kconfig/Kconfig.dts:7198](<../Kconfig/Kconfig.dts#L7198>)                                                                                                                 |
|   bool | `CONFIG_DT_HAS_SOC_NV_FLASH_ENABLED` (h)                     |                             y | default  | [Kconfig/Kconfig.dts:14718](<../Kconfig/Kconfig.dts#L14718>)                                                                                                               |
|   bool | `CONFIG_DT_HAS_ZEPHYR_MAPPED_PARTITION_ENABLED` (h)          |                             y | default  | [Kconfig/Kconfig.dts:19398](<../Kconfig/Kconfig.dts#L19398>)                                                                                                               |
|   bool | `CONFIG_DT_HAS_ZEPHYR_MEMORY_REGION_ENABLED` (h)             |                             y | default  | [Kconfig/Kconfig.dts:19443](<../Kconfig/Kconfig.dts#L19443>)                                                                                                               |
|   bool | `CONFIG_DT_HAS_ZEPHYR_POWER_STATE_ENABLED` (h)               |                             y | default  | [Kconfig/Kconfig.dts:19593](<../Kconfig/Kconfig.dts#L19593>)                                                                                                               |
|   bool | `CONFIG_ENTROPY_NODE_ENABLED` (h)                            |                             y | default  | [zephyr/subsys/random/Kconfig:109](<../../zephyr/subsys/random/Kconfig#L109>)                                                                                              |
|    int | `CONFIG_ESP32_DPORT_DIS_INTERRUPT_LVL` (h)                   |                             5 | default  | [modules/hal/espressif/zephyr/Kconfig:134](<../../modules/hal/espressif/zephyr/Kconfig#L134>)                                                                              |
|    int | `CONFIG_ESP32_EFUSE_MAX_BLK_LEN` (h)                         |                           192 | default  | [zephyr/soc/espressif/common/Kconfig.efuse:44](<../../zephyr/soc/espressif/common/Kconfig.efuse#L44>)                                                                      |
|    int | `CONFIG_ESP32_UNIVERSAL_MAC_ADDRESSES` (h)                   |                             4 | default  | [zephyr/soc/espressif/esp32/Kconfig.mac:43](<../../zephyr/soc/espressif/esp32/Kconfig.mac#L43>)                                                                            |
| string | `CONFIG_ESPTOOLPY_AFTER` (h)                                 |                 "hard\_reset" | default  | [zephyr/soc/espressif/common/Kconfig.esptool:248](<../../zephyr/soc/espressif/common/Kconfig.esptool#L248>)                                                                |
| string | `CONFIG_ESPTOOLPY_BEFORE` (h)                                |              "default\_reset" | default  | [zephyr/soc/espressif/common/Kconfig.esptool:226](<../../zephyr/soc/espressif/common/Kconfig.esptool#L226>)                                                                |
| string | `CONFIG_ESPTOOLPY_FLASHFREQ` (h)                             |                         "40m" | default  | [zephyr/soc/espressif/common/Kconfig.esptool:147](<../../zephyr/soc/espressif/common/Kconfig.esptool#L147>)                                                                |
| string | `CONFIG_ESPTOOLPY_FLASHMODE` (h)                             |                         "dio" | default  | [zephyr/soc/espressif/common/Kconfig.esptool:83](<../../zephyr/soc/espressif/common/Kconfig.esptool#L83>)                                                                  |
| string | `CONFIG_ESPTOOLPY_FLASHSIZE` (h)                             |                         "2MB" | default  | [zephyr/soc/espressif/common/Kconfig.esptool:187](<../../zephyr/soc/espressif/common/Kconfig.esptool#L187>)                                                                |
|    int | `CONFIG_ESP_CONSOLE_UART_BAUDRATE` (h)                       |                        115200 | default  | [zephyr/soc/espressif/common/Kconfig.console:70](<../../zephyr/soc/espressif/common/Kconfig.console#L70>)                                                                  |
|    int | `CONFIG_ESP_CONSOLE_UART_NUM` (h)                            |                             0 | default  | [zephyr/soc/espressif/common/Kconfig.console:62](<../../zephyr/soc/espressif/common/Kconfig.console#L62>)                                                                  |
|   bool | `CONFIG_ESP_CONSOLE_UART` (h)                                |                             y | default  | [zephyr/soc/espressif/common/Kconfig.console:53](<../../zephyr/soc/espressif/common/Kconfig.console#L53>)                                                                  |
|   bool | `CONFIG_ESP_CONSOLE` (h)                                     |                             y | default  | [zephyr/soc/espressif/common/Kconfig.console:78](<../../zephyr/soc/espressif/common/Kconfig.console#L78>)                                                                  |
|    int | `CONFIG_ESP_DEFAULT_CPU_FREQ_MHZ` (h)                        |                           240 | default  | [modules/hal/espressif/zephyr/Kconfig:115](<../../modules/hal/espressif/zephyr/Kconfig#L115>)                                                                              |
|   bool | `CONFIG_ESP_MAC_ADDR_UNIVERSE_BT` (h)                        |                             y | selected | `ESP32_UNIVERSAL_MAC_ADDRESSES_FOUR && <choice ESP32_UNIVERSAL_MAC_ADDRESSES>`                                                                                             |
|   bool | `CONFIG_ESP_MAC_ADDR_UNIVERSE_ETH` (h)                       |                             y | selected | `ESP32_UNIVERSAL_MAC_ADDRESSES_FOUR && <choice ESP32_UNIVERSAL_MAC_ADDRESSES>`                                                                                             |
|   bool | `CONFIG_ESP_MAC_ADDR_UNIVERSE_WIFI_AP` (h)                   |                             y | selected | `ESP32_UNIVERSAL_MAC_ADDRESSES_FOUR && <choice ESP32_UNIVERSAL_MAC_ADDRESSES>`                                                                                             |
|   bool | `CONFIG_ESP_MAC_ADDR_UNIVERSE_WIFI_STA` (h)                  |                             y | selected | `ESP32_UNIVERSAL_MAC_ADDRESSES_FOUR && <choice ESP32_UNIVERSAL_MAC_ADDRESSES>`                                                                                             |
|   bool | `CONFIG_ESP_MAC_UNIVERSAL_MAC_ADDRESSES_FOUR` (h)            |                             y | selected | `ESP32_UNIVERSAL_MAC_ADDRESSES_FOUR && <choice ESP32_UNIVERSAL_MAC_ADDRESSES>`                                                                                             |
|   bool | `CONFIG_ESP_PHY_ENABLED` (h)                                 |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:158](<../../modules/hal/espressif/zephyr/Kconfig#L158>)                                                                              |
|   bool | `CONFIG_ESP_PLATFORM` (h)                                    |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:9](<../../modules/hal/espressif/zephyr/Kconfig#L9>)                                                                                  |
|   bool | `CONFIG_ESP_SLEEP_GPIO_ENABLE_INTERNAL_RESISTORS` (h)        |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:307](<../../modules/hal/espressif/zephyr/Kconfig#L307>)                                                                              |
|   bool | `CONFIG_ESP_SLEEP_RTC_BUS_ISO_WORKAROUND` (h)                |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:288](<../../modules/hal/espressif/zephyr/Kconfig#L288>)                                                                              |
|   bool | `CONFIG_ESP_SYSTEM_CHECK_INT_LEVEL_4` (h)                    |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:154](<../../modules/hal/espressif/zephyr/Kconfig#L154>)                                                                              |
|   bool | `CONFIG_ESP_SYSTEM_SINGLE_CORE_MODE` (h)                     |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:138](<../../modules/hal/espressif/zephyr/Kconfig#L138>)                                                                              |
|   bool | `CONFIG_ESP_TIMER_IMPL_TG0_LAC` (h)                          |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:249](<../../modules/hal/espressif/zephyr/Kconfig#L249>)                                                                              |
|    int | `CONFIG_ESP_TIMER_INTERRUPT_LEVEL` (h)                       |                             1 | default  | [modules/hal/espressif/zephyr/Kconfig:120](<../../modules/hal/espressif/zephyr/Kconfig#L120>)                                                                              |
|   bool | `CONFIG_FULL_LIBC_SUPPORTED` (h)                             |                             y | selected | `PICOLIBC_SUPPORTED && (y = y \|\| (ZEPHYR_PICOLIBC_MODULE && !REQUIRES_FULL_LIBCPP))`                                                                                     |
|    int | `CONFIG_GEN_IRQ_START_VECTOR` (h)                            |                             0 | default  | [zephyr/arch/Kconfig:748](<../../zephyr/arch/Kconfig#L748>)                                                                                                                |
|   bool | `CONFIG_HARVARD` (h)                                         |                             y | default  | [zephyr/soc/espressif/common/Kconfig.defconfig:71](<../../zephyr/soc/espressif/common/Kconfig.defconfig#L71>)                                                              |
|   bool | `CONFIG_HAS_ESPRESSIF_HAL` (h)                               |                             y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                                           |
|   bool | `CONFIG_HAS_PM` (h)                                          |                             y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                                           |
|   bool | `CONFIG_HAS_POWEROFF` (h)                                    |                             y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                                           |
|    int | `CONFIG_HEAP_MEM_POOL_ADD_SIZE_BOARD` (h)                    |                          4096 | default  | [zephyr/boards/espressif/esp32\_devkitc/Kconfig:7](<../../zephyr/boards/espressif/esp32_devkitc/Kconfig#L7>)                                                               |
|    hex | `CONFIG_IDF_FIRMWARE_CHIP_ID` (h)                            |                        0x0000 | default  | [modules/hal/espressif/zephyr/Kconfig:171](<../../modules/hal/espressif/zephyr/Kconfig#L171>)                                                                              |
|   bool | `CONFIG_IDF_TARGET_ARCH_XTENSA` (h)                          |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:146](<../../modules/hal/espressif/zephyr/Kconfig#L146>)                                                                              |
|   bool | `CONFIG_IDF_TARGET_ESP32` (h)                                |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:209](<../../modules/hal/espressif/zephyr/Kconfig#L209>)                                                                              |
| string | `CONFIG_IDF_TARGET` (h)                                      |                       "esp32" | default  | [modules/hal/espressif/zephyr/Kconfig:196](<../../modules/hal/espressif/zephyr/Kconfig#L196>)                                                                              |
|   bool | `CONFIG_LD_LINKER_SCRIPT_SUPPORTED` (h)                      |                             y | default  | [zephyr/Kconfig.zephyr:196](<../../zephyr/Kconfig.zephyr#L196>)                                                                                                            |
|    int | `CONFIG_LINKER_ITERABLE_SUBALIGN` (h)                        |                             4 | default  | [zephyr/Kconfig.zephyr:344](<../../zephyr/Kconfig.zephyr#L344>)                                                                                                            |
|   bool | `CONFIG_LITTLE_ENDIAN` (h)                                   |                             y | default  | [zephyr/arch/Kconfig:283](<../../zephyr/arch/Kconfig#L283>)                                                                                                                |
|   bool | `CONFIG_LOG_TIMESTAMP_SOURCE_RTOS` (h)                       |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:130](<../../modules/hal/espressif/zephyr/Kconfig#L130>)                                                                              |
|   bool | `CONFIG_MINIMAL_LIBC_SUPPORTED` (h)                          |                             y | default  | [zephyr/lib/libc/Kconfig:42](<../../zephyr/lib/libc/Kconfig#L42>)                                                                                                          |
|    hex | `CONFIG_MMU_PAGE_SIZE` (h)                                   |                       0x10000 | default  | [zephyr/soc/espressif/common/Kconfig.flash:8](<../../zephyr/soc/espressif/common/Kconfig.flash#L8>)                                                                        |
|   bool | `CONFIG_MULTITHREADING` (h)                                  |                             y | default  | [zephyr/kernel/Kconfig:14](<../../zephyr/kernel/Kconfig#L14>)                                                                                                              |
|   bool | `CONFIG_NEED_LIBC_MEM_PARTITION` (h)                         |                             y | selected | `PICOLIBC && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>` \|\| <br> `COMMON_LIBC_MALLOC && COMMON_LIBC_MALLOC_ARENA_SIZE != 0`                                      |
|   bool | `CONFIG_PICOLIBC_DEFAULT` (h)                                |                             y | default  | [opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig:21](<../../../../../opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig#L21>)                                                             |
|   bool | `CONFIG_PICOLIBC_SUPPORTED` (h)                              |                             y | default  | [zephyr/lib/libc/Kconfig:58](<../../zephyr/lib/libc/Kconfig#L58>)                                                                                                          |
|    int | `CONFIG_PM_SLP_SPIRAM_HALFSLEEP_EXIT_WAIT_DELAY` (h)         |                           150 | default  | [modules/hal/espressif/zephyr/Kconfig:200](<../../modules/hal/espressif/zephyr/Kconfig#L200>)                                                                              |
|   bool | `CONFIG_PREEMPT_ENABLED` (h)                                 |                             y | default  | [zephyr/kernel/Kconfig:81](<../../zephyr/kernel/Kconfig#L81>)                                                                                                              |
|    int | `CONFIG_RESERVE_RTC_MEM` (h)                                 |                            24 | default  | [zephyr/soc/espressif/Kconfig:41](<../../zephyr/soc/espressif/Kconfig#L41>)                                                                                                |
|    int | `CONFIG_SEM_LOCK_STRIPES` (h)                                |                             1 | default  | [zephyr/kernel/Kconfig:355](<../../zephyr/kernel/Kconfig#L355>)                                                                                                            |
|   bool | `CONFIG_SERIAL_HAS_DRIVER` (h)                               |                             y | selected | `UART_ESP32 && DT_HAS_ESPRESSIF_ESP32_UART_ENABLED && SERIAL`                                                                                                              |
|   bool | `CONFIG_SERIAL_SUPPORT_INTERRUPT` (h)                        |                             y | selected | `UART_ESP32 && DT_HAS_ESPRESSIF_ESP32_UART_ENABLED && SERIAL`                                                                                                              |
|    int | `CONFIG_SOC_ADC_ATTEN_NUM` (h)                               |                             4 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:236](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L236>) |
|    int | `CONFIG_SOC_ADC_DIGI_DATA_BYTES_PER_CONV` (h)                |                             4 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:256](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L256>) |
|    int | `CONFIG_SOC_ADC_DIGI_MAX_BITWIDTH` (h)                       |                            12 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:248](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L248>) |
|    int | `CONFIG_SOC_ADC_DIGI_MIN_BITWIDTH` (h)                       |                             9 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:244](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L244>) |
|    int | `CONFIG_SOC_ADC_DIGI_MONITOR_NUM` (h)                        |                             0 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:260](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L260>) |
|    int | `CONFIG_SOC_ADC_DIGI_RESULT_BYTES` (h)                       |                             2 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:252](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L252>) |
|   bool | `CONFIG_SOC_ADC_DIG_CTRL_SUPPORTED` (h)                      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:224](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L224>) |
|   bool | `CONFIG_SOC_ADC_DMA_SUPPORTED` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:228](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L228>) |
|    int | `CONFIG_SOC_ADC_PATT_LEN_MAX` (h)                            |                            16 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:240](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L240>) |
|    int | `CONFIG_SOC_ADC_PERIPH_NUM` (h)                              |                             2 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:232](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L232>) |
|   bool | `CONFIG_SOC_ADC_RTC_CTRL_SUPPORTED` (h)                      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:220](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L220>) |
|   bool | `CONFIG_SOC_ADC_SHARED_POWER` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:264](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L264>) |
|   bool | `CONFIG_SOC_ADC_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:12](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L12>)   |
|   bool | `CONFIG_SOC_AES_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:128](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L128>) |
|   bool | `CONFIG_SOC_AES_SUPPORT_AES_128` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:628](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L628>) |
|   bool | `CONFIG_SOC_AES_SUPPORT_AES_192` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:632](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L632>) |
|   bool | `CONFIG_SOC_AES_SUPPORT_AES_256` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:636](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L636>) |
|   bool | `CONFIG_SOC_BLE_MESH_SUPPORTED` (h)                          |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:768](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L768>) |
|   bool | `CONFIG_SOC_BLE_MULTI_CONN_OPTIMIZATION` (h)                 |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:788](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L788>) |
|   bool | `CONFIG_SOC_BLE_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:764](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L764>) |
|   bool | `CONFIG_SOC_BLUFI_SUPPORTED` (h)                             |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:780](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L780>) |
|   bool | `CONFIG_SOC_BOD_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:152](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L152>) |
|   bool | `CONFIG_SOC_BROWNOUT_RESET_SUPPORTED` (h)                    |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:268](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L268>) |
|   bool | `CONFIG_SOC_BT_CLASSIC_SUPPORTED` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:772](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L772>) |
|   bool | `CONFIG_SOC_BT_H2C_ENC_KEY_CTRL_ENH_VSC_SUPPORTED` (h)       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:784](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L784>) |
|   bool | `CONFIG_SOC_BT_SUPPORTED` (h)                                |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:36](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L36>)   |
|    int | `CONFIG_SOC_CAPS_ECO_VER_MAX` (h)                            |                           301 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:8](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L8>)     |
|   bool | `CONFIG_SOC_CCOMP_TIMER_SUPPORTED` (h)                       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:72](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L72>)   |
|   bool | `CONFIG_SOC_CLK_APLL_SUPPORTED` (h)                          |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:708](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L708>) |
|   bool | `CONFIG_SOC_CLK_LP_FAST_SUPPORT_XTAL_D4` (h)                 |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:728](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L728>) |
|   bool | `CONFIG_SOC_CLK_RC_FAST_D256_SUPPORTED` (h)                  |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:712](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L712>) |
|   bool | `CONFIG_SOC_CLK_RC_FAST_SUPPORT_CALIBRATION` (h)             |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:720](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L720>) |
|   bool | `CONFIG_SOC_CLK_TREE_SUPPORTED` (h)                          |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:160](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L160>) |
|   bool | `CONFIG_SOC_CLK_XTAL32K_SUPPORTED` (h)                       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:724](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L724>) |
|   bool | `CONFIG_SOC_CONFIGURABLE_VDDSDIO_SUPPORTED` (h)              |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:696](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L696>) |
|    int | `CONFIG_SOC_CPU_BREAKPOINTS_NUM` (h)                         |                             2 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:296](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L296>) |
|    int | `CONFIG_SOC_CPU_CORES_NUM` (h)                               |                             2 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:280](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L280>) |
|   bool | `CONFIG_SOC_CPU_HAS_FPU` (h)                                 |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:288](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L288>) |
|    int | `CONFIG_SOC_CPU_INTR_NUM` (h)                                |                            32 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:284](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L284>) |
|    int | `CONFIG_SOC_CPU_WATCHPOINTS_NUM` (h)                         |                             2 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:300](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L300>) |
|    hex | `CONFIG_SOC_CPU_WATCHPOINT_MAX_REGION_SIZE` (h)              |                          0x40 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:304](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L304>) |
|    int | `CONFIG_SOC_DAC_CHAN_NUM` (h)                                |                             2 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:308](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L308>) |
|   bool | `CONFIG_SOC_DAC_DMA_16BIT_ALIGN` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:316](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L316>) |
|    int | `CONFIG_SOC_DAC_RESOLUTION` (h)                              |                             8 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:312](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L312>) |
|   bool | `CONFIG_SOC_DAC_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:16](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L16>)   |
|   bool | `CONFIG_SOC_DEEP_SLEEP_SUPPORTED` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:192](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L192>) |
|    int | `CONFIG_SOC_DPORT_WORKAROUND_DIS_INTERRUPT_LVL` (h)          |                             5 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:208](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L208>) |
|    int | `CONFIG_SOC_EFUSE_SECURE_BOOT_KEY_DIGESTS` (h)               |                             1 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:644](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L644>) |
|   bool | `CONFIG_SOC_EFUSE_SUPPORTED` (h)                             |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:60](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L60>)   |
|   bool | `CONFIG_SOC_EMAC_REF_CLK_FROM_APLL` (h)                      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:804](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L804>) |
|   bool | `CONFIG_SOC_EMAC_RMII_CLK_OUT_INTERNAL_LOOPBACK` (h)         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:800](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L800>) |
|   bool | `CONFIG_SOC_EMAC_SUPPORTED` (h)                              |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:64](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L64>)   |
|   bool | `CONFIG_SOC_ESP32_FLASH_SUPPORTED` (h)                       |                             y | default  | [zephyr/soc/espressif/esp32/Kconfig.caps:6](<../../zephyr/soc/espressif/esp32/Kconfig.caps#L6>)                                                                            |
|   bool | `CONFIG_SOC_ESP32_PM_SUPPORT_VDDSDIO_PD` (h)                 |                             y | default  | [zephyr/soc/espressif/esp32/Kconfig.caps:10](<../../zephyr/soc/espressif/esp32/Kconfig.caps#L10>)                                                                          |
|   bool | `CONFIG_SOC_ESP32_PROCPU` (h)                                |                             y | selected | `BOARD_ESP32_DEVKITC && (BOARD_ESP32_DEVKITC_ESP32_PROCPU \|\| BOARD_ESP32_DEVKITC_ESP32_PROCPU_QEMU)` \|\| <br> `BOARD_ESP32_DEVKITC && BOARD_ESP32_DEVKITC_ESP32_PROCPU` |
|   bool | `CONFIG_SOC_ESP32_WIFI_SUPPORT_VARIABLE_BEACON_WINDOW` (h)   |                             y | default  | [zephyr/soc/espressif/esp32/Kconfig.caps:14](<../../zephyr/soc/espressif/esp32/Kconfig.caps#L14>)                                                                          |
|   bool | `CONFIG_SOC_ESP32` (h)                                       |                             y | selected | `BOARD_ESP32_DEVKITC`                                                                                                                                                      |
|   bool | `CONFIG_SOC_FAMILY_ESPRESSIF_ESP32` (h)                      |                             y | selected | `SOC_SERIES_ESP32`                                                                                                                                                         |
| string | `CONFIG_SOC_FAMILY` (h)                                      |            "espressif\_esp32" | default  | [zephyr/soc/espressif/Kconfig.soc:8](<../../zephyr/soc/espressif/Kconfig.soc#L8>)                                                                                          |
|    int | `CONFIG_SOC_FLASH_ENCRYPTED_XTS_AES_BLOCK_MAX` (h)           |                            32 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:648](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L648>) |
|   bool | `CONFIG_SOC_FLASH_ENC_SUPPORTED` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:140](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L140>) |
|   bool | `CONFIG_SOC_FLASH_ESP32` (h)                                 |                             y | default  | [zephyr/soc/espressif/common/Kconfig.defconfig:89](<../../zephyr/soc/espressif/common/Kconfig.defconfig#L89>)                                                              |
|   bool | `CONFIG_SOC_GPIO_CLOCKOUT_BY_IO_MUX` (h)                     |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:352](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L352>) |
|    int | `CONFIG_SOC_GPIO_CLOCKOUT_CHANNEL_NUM` (h)                   |                             3 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:356](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L356>) |
|    int | `CONFIG_SOC_GPIO_HP_PERIPH_PD_SLEEP_WAKEABLE_MASK` (h)       |                             0 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:332](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L332>) |
|    int | `CONFIG_SOC_GPIO_IN_RANGE_MAX` (h)                           |                            39 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:340](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L340>) |
|    int | `CONFIG_SOC_GPIO_OUT_RANGE_MAX` (h)                          |                            33 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:344](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L344>) |
|    int | `CONFIG_SOC_GPIO_PIN_COUNT` (h)                              |                            40 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:324](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L324>) |
|    int | `CONFIG_SOC_GPIO_PORT` (h)                                   |                             1 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:320](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L320>) |
|   bool | `CONFIG_SOC_GPIO_SUPPORT_HP_PERIPH_PD_SLEEP_WAKEUP` (h)      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:328](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L328>) |
|    hex | `CONFIG_SOC_GPIO_VALID_DIGITAL_IO_PAD_MASK` (h)              |                      0xEF0FEA | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:348](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L348>) |
|    hex | `CONFIG_SOC_GPIO_VALID_GPIO_MASK` (h)                        |                  0xFFFFFFFFFF | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:336](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L336>) |
|   bool | `CONFIG_SOC_GPSPI_SUPPORTED` (h)                             |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:112](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L112>) |
|   bool | `CONFIG_SOC_GPTIMER_SUPPORTED` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:28](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L28>)   |
|   bool | `CONFIG_SOC_HP_CPU_HAS_MULTIPLE_CORES` (h)                   |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:292](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L292>) |
|    int | `CONFIG_SOC_HP_I2C_NUM` (h)                                  |                             2 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:364](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L364>) |
|    int | `CONFIG_SOC_I2C_NUM` (h)                                     |                             2 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:360](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L360>) |
|   bool | `CONFIG_SOC_I2C_STOP_INDEPENDENT` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:380](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L380>) |
|   bool | `CONFIG_SOC_I2C_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:120](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L120>) |
|   bool | `CONFIG_SOC_I2C_SUPPORT_10BIT_ADDR` (h)                      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:372](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L372>) |
|   bool | `CONFIG_SOC_I2C_SUPPORT_APB` (h)                             |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:368](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L368>) |
|   bool | `CONFIG_SOC_I2C_SUPPORT_SLAVE` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:376](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L376>) |
|   bool | `CONFIG_SOC_I2S_HW_VERSION_1` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:384](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L384>) |
|   bool | `CONFIG_SOC_I2S_I80_LCD_SUPPORTED` (h)                       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:96](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L96>)   |
|    int | `CONFIG_SOC_I2S_PDM_MAX_RX_LINES` (h)                        |                             1 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:416](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L416>) |
|    int | `CONFIG_SOC_I2S_PDM_MAX_TX_LINES` (h)                        |                             1 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:412](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L412>) |
|   bool | `CONFIG_SOC_I2S_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:92](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L92>)   |
|   bool | `CONFIG_SOC_I2S_SUPPORTS_APLL` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:388](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L388>) |
|   bool | `CONFIG_SOC_I2S_SUPPORTS_PCM2PDM` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:400](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L400>) |
|   bool | `CONFIG_SOC_I2S_SUPPORTS_PDM2PCM` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:408](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L408>) |
|   bool | `CONFIG_SOC_I2S_SUPPORTS_PDM_RX` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:404](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L404>) |
|   bool | `CONFIG_SOC_I2S_SUPPORTS_PDM_TX` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:396](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L396>) |
|   bool | `CONFIG_SOC_I2S_SUPPORTS_PDM` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:392](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L392>) |
|   bool | `CONFIG_SOC_IDCACHE_PER_CORE` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:276](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L276>) |
|   bool | `CONFIG_SOC_LCD_I80_SUPPORTED` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:100](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L100>) |
|    int | `CONFIG_SOC_LEDC_CHANNEL_NUM` (h)                            |                             8 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:440](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L440>) |
|   bool | `CONFIG_SOC_LEDC_HAS_TIMER_SPECIFIC_MUX` (h)                 |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:420](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L420>) |
|   bool | `CONFIG_SOC_LEDC_SUPPORTED` (h)                              |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:116](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L116>) |
|   bool | `CONFIG_SOC_LEDC_SUPPORT_APB_CLOCK` (h)                      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:424](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L424>) |
|   bool | `CONFIG_SOC_LEDC_SUPPORT_HS_MODE` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:432](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L432>) |
|   bool | `CONFIG_SOC_LEDC_SUPPORT_REF_TICK` (h)                       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:428](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L428>) |
|    int | `CONFIG_SOC_LEDC_TIMER_BIT_WIDTH` (h)                        |                            20 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:444](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L444>) |
|    int | `CONFIG_SOC_LEDC_TIMER_NUM` (h)                              |                             4 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:436](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L436>) |
|   bool | `CONFIG_SOC_LIGHT_SLEEP_SUPPORTED` (h)                       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:188](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L188>) |
|   bool | `CONFIG_SOC_LP_PERIPH_SHARE_INTERRUPT` (h)                   |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:196](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L196>) |
|    int | `CONFIG_SOC_LP_TIMER_BIT_WIDTH_HI` (h)                       |                            16 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:516](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L516>) |
|    int | `CONFIG_SOC_LP_TIMER_BIT_WIDTH_LO` (h)                       |                            32 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:512](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L512>) |
|   bool | `CONFIG_SOC_MCPWM_SUPPORTED` (h)                             |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:24](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L24>)   |
|    int | `CONFIG_SOC_MEMSPI_ENCRYPTION_ALIGNMENT` (h)                 |                            16 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:588](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L588>) |
|    int | `CONFIG_SOC_MMU_LINEAR_ADDRESS_REGION_NUM` (h)               |                             3 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:452](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L452>) |
|    int | `CONFIG_SOC_MMU_PERIPH_NUM` (h)                              |                             2 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:448](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L448>) |
|    int | `CONFIG_SOC_MPI_MEM_BLOCKS_NUM` (h)                          |                             4 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:616](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L616>) |
|    int | `CONFIG_SOC_MPI_OPERATIONS_NUM` (h)                          |                             1 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:620](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L620>) |
|   bool | `CONFIG_SOC_MPI_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:132](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L132>) |
|    hex | `CONFIG_SOC_MPU_MIN_REGION_SIZE` (h)                         |                    0x20000000 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:460](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L460>) |
|    int | `CONFIG_SOC_MPU_REGIONS_MAX_NUM` (h)                         |                             8 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:464](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L464>) |
|   bool | `CONFIG_SOC_MPU_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:168](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L168>) |
| string | `CONFIG_SOC_PART_NUMBER` (h)                                 |                       "ESP32" | default  | [zephyr/soc/espressif/esp32/Kconfig.soc:33](<../../zephyr/soc/espressif/esp32/Kconfig.soc#L33>)                                                                            |
|   bool | `CONFIG_SOC_PCNT_SUPPORTED` (h)                              |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:40](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L40>)   |
|   bool | `CONFIG_SOC_PHY_COMBO_MODULE` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:796](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L796>) |
|    int | `CONFIG_SOC_PHY_DIG_REGS_MEM_SIZE` (h)                       |                            21 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:652](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L652>) |
|   bool | `CONFIG_SOC_PHY_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:44](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L44>)   |
|   bool | `CONFIG_SOC_PM_MODEM_PD_BY_SW` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:700](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L700>) |
|   bool | `CONFIG_SOC_PM_RTC_NOT_SUPPORT_UART2_WAKEUP` (h)             |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:704](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L704>) |
|   bool | `CONFIG_SOC_PM_SUPPORTED` (h)                                |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:200](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L200>) |
|   bool | `CONFIG_SOC_PM_SUPPORT_EXT0_WAKEUP` (h)                      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:656](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L656>) |
|   bool | `CONFIG_SOC_PM_SUPPORT_EXT1_WAKEUP` (h)                      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:660](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L660>) |
|   bool | `CONFIG_SOC_PM_SUPPORT_EXT_WAKEUP` (h)                       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:664](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L664>) |
|   bool | `CONFIG_SOC_PM_SUPPORT_MODEM_PD` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:692](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L692>) |
|   bool | `CONFIG_SOC_PM_SUPPORT_RC_FAST_PD` (h)                       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:684](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L684>) |
|   bool | `CONFIG_SOC_PM_SUPPORT_RTC_FAST_MEM_PD` (h)                  |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:676](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L676>) |
|   bool | `CONFIG_SOC_PM_SUPPORT_RTC_PERIPH_PD` (h)                    |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:672](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L672>) |
|   bool | `CONFIG_SOC_PM_SUPPORT_RTC_SLOW_MEM_PD` (h)                  |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:680](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L680>) |
|   bool | `CONFIG_SOC_PM_SUPPORT_TOUCH_SENSOR_WAKEUP` (h)              |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:668](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L668>) |
|   bool | `CONFIG_SOC_PM_SUPPORT_VDDSDIO_PD` (h)                       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:688](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L688>) |
|   bool | `CONFIG_SOC_REGI2C_SUPPORTED` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:164](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L164>) |
|    int | `CONFIG_SOC_RMT_MEM_WORDS_PER_CHANNEL` (h)                   |                            64 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:476](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L476>) |
|   bool | `CONFIG_SOC_RMT_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:104](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L104>) |
|   bool | `CONFIG_SOC_RNG_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:184](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L184>) |
|    int | `CONFIG_SOC_RSA_MAX_BIT_LEN` (h)                             |                          4096 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:624](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L624>) |
|   bool | `CONFIG_SOC_RTCIO_HOLD_SUPPORTED` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:488](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L488>) |
|   bool | `CONFIG_SOC_RTCIO_INPUT_OUTPUT_SUPPORTED` (h)                |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:484](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L484>) |
|    int | `CONFIG_SOC_RTCIO_PIN_COUNT` (h)                             |                            18 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:480](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L480>) |
|   bool | `CONFIG_SOC_RTCIO_WAKE_SUPPORTED` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:492](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L492>) |
|   bool | `CONFIG_SOC_RTC_CNTL_NEEDS_ATOMIC_ACCESS` (h)                |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:496](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L496>) |
|   bool | `CONFIG_SOC_RTC_FAST_MEM_SUPPORTED` (h)                      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:76](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L76>)   |
|   bool | `CONFIG_SOC_RTC_MEM_SUPPORTED` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:84](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L84>)   |
|   bool | `CONFIG_SOC_RTC_SLOW_CLK_SUPPORT_RC_FAST_D256` (h)           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:716](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L716>) |
|   bool | `CONFIG_SOC_RTC_SLOW_MEM_SUPPORTED` (h)                      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:80](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L80>)   |
|   bool | `CONFIG_SOC_RTC_TIMER_SUPPORTED` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:88](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L88>)   |
|   bool | `CONFIG_SOC_RTC_TIMER_V1` (h)                                |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:520](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L520>) |
|   bool | `CONFIG_SOC_RTC_WDT_SUPPORTED` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:176](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L176>) |
|   bool | `CONFIG_SOC_SDIO_SLAVE_SUPPORTED` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:52](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L52>)   |
|    int | `CONFIG_SOC_SDMMC_DATA_WIDTH_MAX` (h)                        |                             8 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:740](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L740>) |
|   bool | `CONFIG_SOC_SDMMC_HOST_SUPPORTED` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:32](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L32>)   |
|    int | `CONFIG_SOC_SDMMC_NUM_SLOTS` (h)                             |                             2 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:736](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L736>) |
|   bool | `CONFIG_SOC_SDMMC_USE_IOMUX` (h)                             |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:732](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L732>) |
|   bool | `CONFIG_SOC_SDM_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:108](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L108>) |
|   bool | `CONFIG_SOC_SECURE_BOOT_SUPPORTED` (h)                       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:144](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L144>) |
|   bool | `CONFIG_SOC_SECURE_BOOT_V1` (h)                              |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:640](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L640>) |
|   bool | `CONFIG_SOC_SERIES_ESP32` (h)                                |                             y | selected | `SOC_ESP32`                                                                                                                                                                |
| string | `CONFIG_SOC_SERIES` (h)                                      |                       "esp32" | default  | [zephyr/soc/espressif/esp32/Kconfig.soc:27](<../../zephyr/soc/espressif/esp32/Kconfig.soc#L27>)                                                                            |
|   bool | `CONFIG_SOC_SHARED_IDCACHE_SUPPORTED` (h)                    |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:272](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L272>) |
|   bool | `CONFIG_SOC_SHA_ENDIANNESS_BE` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:596](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L596>) |
|   bool | `CONFIG_SOC_SHA_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:136](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L136>) |
|   bool | `CONFIG_SOC_SHA_SUPPORT_PARALLEL_ENG` (h)                    |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:592](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L592>) |
|   bool | `CONFIG_SOC_SHA_SUPPORT_SHA1` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:600](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L600>) |
|   bool | `CONFIG_SOC_SHA_SUPPORT_SHA256` (h)                          |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:604](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L604>) |
|   bool | `CONFIG_SOC_SHA_SUPPORT_SHA384` (h)                          |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:608](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L608>) |
|   bool | `CONFIG_SOC_SHA_SUPPORT_SHA512` (h)                          |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:612](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L612>) |
|   bool | `CONFIG_SOC_SPIRAM_SUPPORTED` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:580](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L580>) |
|   bool | `CONFIG_SOC_SPI_EXTERNAL_NOR_FLASH_SUPPORTED` (h)            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:204](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L204>) |
|   bool | `CONFIG_SOC_SPI_FLASH_SUPPORTED` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:180](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L180>) |
|   bool | `CONFIG_SOC_SPI_HD_BOTH_INOUT_SUPPORTED` (h)                 |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:504](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L504>) |
|    int | `CONFIG_SOC_SPI_MAXIMUM_BUFFER_SIZE` (h)                     |                            64 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:508](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L508>) |
|   bool | `CONFIG_SOC_SPI_MEM_SUPPORT_CONFIG_GPIO_BY_EFUSE` (h)        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:584](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L584>) |
|    int | `CONFIG_SOC_SPI_PERIPH_NUM` (h)                              |                             3 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:500](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L500>) |
|   bool | `CONFIG_SOC_SUPPORT_COEXISTENCE` (h)                         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:124](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L124>) |
| string | `CONFIG_SOC_TOOLCHAIN_NAME` (h)                              |            "espressif\_esp32" | default  | [zephyr/soc/espressif/esp32/Kconfig.soc:37](<../../zephyr/soc/espressif/esp32/Kconfig.soc#L37>)                                                                            |
|    int | `CONFIG_SOC_TOUCH_MAX_CHAN_ID` (h)                           |                             9 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:532](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L532>) |
|    int | `CONFIG_SOC_TOUCH_MIN_CHAN_ID` (h)                           |                             0 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:528](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L528>) |
|    int | `CONFIG_SOC_TOUCH_SAMPLE_CFG_NUM` (h)                        |                             1 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:540](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L540>) |
|   bool | `CONFIG_SOC_TOUCH_SENSOR_SUPPORTED` (h)                      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:148](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L148>) |
|    int | `CONFIG_SOC_TOUCH_SENSOR_VERSION` (h)                        |                             1 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:524](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L524>) |
|   bool | `CONFIG_SOC_TOUCH_SUPPORT_SLEEP_WAKEUP` (h)                  |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:536](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L536>) |
|    int | `CONFIG_SOC_TWAI_CONTROLLER_NUM` (h)                         |                             1 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:544](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L544>) |
|    int | `CONFIG_SOC_TWAI_MASK_FILTER_NUM` (h)                        |                             1 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:548](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L548>) |
|   bool | `CONFIG_SOC_TWAI_SUPPORTED` (h)                              |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:56](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L56>)   |
|    int | `CONFIG_SOC_UART_BITRATE_MAX` (h)                            |                       5000000 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:572](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L572>) |
|    int | `CONFIG_SOC_UART_FIFO_LEN` (h)                               |                           128 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:568](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L568>) |
|    int | `CONFIG_SOC_UART_HP_NUM` (h)                                 |                             3 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:556](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L556>) |
|    int | `CONFIG_SOC_UART_NUM` (h)                                    |                             3 | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:552](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L552>) |
|   bool | `CONFIG_SOC_UART_SUPPORTED` (h)                              |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:20](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L20>)   |
|   bool | `CONFIG_SOC_UART_SUPPORT_APB_CLK` (h)                        |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:560](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L560>) |
|   bool | `CONFIG_SOC_UART_SUPPORT_REF_TICK` (h)                       |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:564](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L564>) |
|   bool | `CONFIG_SOC_UART_WAKEUP_SUPPORT_ACTIVE_THRESH_MODE` (h)      |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:576](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L576>) |
|   bool | `CONFIG_SOC_ULP_FSM_SUPPORTED` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:156](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L156>) |
|   bool | `CONFIG_SOC_ULP_HAS_ADC` (h)                                 |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:792](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L792>) |
|   bool | `CONFIG_SOC_ULP_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:68](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L68>)   |
|   bool | `CONFIG_SOC_WDT_SUPPORTED` (h)                               |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:172](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L172>) |
|   bool | `CONFIG_SOC_WIFI_CSI_SUPPORT` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:748](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L748>) |
|   bool | `CONFIG_SOC_WIFI_MESH_SUPPORT` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:752](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L752>) |
|   bool | `CONFIG_SOC_WIFI_NAN_SUPPORT` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:760](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L760>) |
|   bool | `CONFIG_SOC_WIFI_SUPPORTED` (h)                              |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:48](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L48>)   |
|   bool | `CONFIG_SOC_WIFI_SUPPORT_VARIABLE_BEACON_WINDOW` (h)         |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:756](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L756>) |
|   bool | `CONFIG_SOC_WIFI_WAPI_SUPPORT` (h)                           |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:744](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L744>) |
|   bool | `CONFIG_SOC_XTAL_SUPPORT_26M` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:212](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L212>) |
|   bool | `CONFIG_SOC_XTAL_SUPPORT_40M` (h)                            |                             y | default  | [modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc\_caps.in:216](<../../modules/hal/espressif/components/soc/esp32/include/soc/Kconfig.soc_caps.in#L216>) |
| string | `CONFIG_SOC` (h)                                             |                       "esp32" | default  | [zephyr/soc/espressif/esp32/Kconfig.soc:30](<../../zephyr/soc/espressif/esp32/Kconfig.soc#L30>)                                                                            |
|   bool | `CONFIG_SPIRAM_ALLOW_BSS_SEG_EXTERNAL_MEMORY` (h)            |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:184](<../../modules/hal/espressif/zephyr/Kconfig#L184>)                                                                              |
|   bool | `CONFIG_SPIRAM_ALLOW_NOINIT_SEG_EXTERNAL_MEMORY` (h)         |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:190](<../../modules/hal/espressif/zephyr/Kconfig#L190>)                                                                              |
|   bool | `CONFIG_SPI_FLASH_PLACE_FUNCTIONS_IN_IRAM` (h)               |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:150](<../../modules/hal/espressif/zephyr/Kconfig#L150>)                                                                              |
|   bool | `CONFIG_SPI_FLASH_VENDOR_MXIC_SUPPORTED` (h)                 |                             y | default  | [zephyr/soc/espressif/common/Kconfig.flash:12](<../../zephyr/soc/espressif/common/Kconfig.flash#L12>)                                                                      |
|    hex | `CONFIG_SRAM_OFFSET` (h)                                     |                             0 | default  | [zephyr/Kconfig.zephyr:263](<../../zephyr/Kconfig.zephyr#L263>)                                                                                                            |
|    int | `CONFIG_SYS_HEAP_HARDENING_LEVEL` (h)                        |                             1 | default  | [zephyr/lib/heap/Kconfig:149](<../../zephyr/lib/heap/Kconfig#L149>)                                                                                                        |
|   bool | `CONFIG_TC_PROVIDES_POSIX_C_LANG_SUPPORT_R` (h)              |                             y | selected | `PICOLIBC && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>`                                                                                                           |
|   bool | `CONFIG_TICKLESS_CAPABLE` (h)                                |                             y | selected | `XTENSA_TIMER && XTENSA && SYS_CLOCK_EXISTS`                                                                                                                               |
|   bool | `CONFIG_TIMER_HAS_64BIT_CYCLE_COUNTER` (h)                   |                             y | selected | `XTENSA_TIMER && XTENSA && SYS_CLOCK_EXISTS`                                                                                                                               |
|   bool | `CONFIG_TOOLCHAIN_HAS_BUILTIN_FFS` (h)                       |                             y | default  | [zephyr/arch/Kconfig:1515](<../../zephyr/arch/Kconfig#L1515>)                                                                                                              |
|   bool | `CONFIG_TOOLCHAIN_SUPPORTS_GNU_EXTENSIONS` (h)               |                             y | selected | `TOOLCHAIN_ZEPHYR_SUPPORTS_GNU_EXTENSIONS`                                                                                                                                 |
|   bool | `CONFIG_TOOLCHAIN_SUPPORTS_STATIC_INIT_GNU` (h)              |                             y | default  | [zephyr/kernel/Kconfig:1137](<../../zephyr/kernel/Kconfig#L1137>)                                                                                                          |
|   bool | `CONFIG_TOOLCHAIN_SUPPORTS_THREAD_LOCAL_STORAGE` (h)         |                             y | selected | `TOOLCHAIN_ZEPHYR_SUPPORTS_THREAD_LOCAL_STORAGE`                                                                                                                           |
|   bool | `CONFIG_TOOLCHAIN_SUPPORTS_VARIABLE_CLEANUP_ATTRIBUTE` (h)   |                             y | default  | [zephyr/Kconfig.zephyr:620](<../../zephyr/Kconfig.zephyr#L620>)                                                                                                            |
|   bool | `CONFIG_TOOLCHAIN_SUPPORTS_VLA_IN_STATEMENTS` (h)            |                             y | default  | [zephyr/Kconfig.zephyr:613](<../../zephyr/Kconfig.zephyr#L613>)                                                                                                            |
|   bool | `CONFIG_TOOLCHAIN_ZEPHYR_1_0` (h)                            |                             y | default  | [opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig:4](<../../../../../opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig#L4>)                                                               |
|   bool | `CONFIG_TOOLCHAIN_ZEPHYR_SUPPORTS_GNU_EXTENSIONS` (h)        |                             y | default  | [opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig:11](<../../../../../opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig#L11>)                                                             |
|   bool | `CONFIG_TOOLCHAIN_ZEPHYR_SUPPORTS_THREAD_LOCAL_STORAGE` (h)  |                             y | default  | [opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig:7](<../../../../../opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig#L7>)                                                               |
|   bool | `CONFIG_USE_SWITCH_SUPPORTED` (h)                            |                             y | selected | `XTENSA`                                                                                                                                                                   |
|   bool | `CONFIG_XTAL_FREQ_40` (h)                                    |                             y | default  | [modules/hal/espressif/zephyr/Kconfig:77](<../../modules/hal/espressif/zephyr/Kconfig#L77>)                                                                                |
|    int | `CONFIG_XTAL_FREQ_HZ` (h)                                    |                      40000000 | default  | [modules/hal/espressif/zephyr/Kconfig:56](<../../modules/hal/espressif/zephyr/Kconfig#L56>)                                                                                |
|    int | `CONFIG_XTAL_FREQ` (h)                                       |                            40 | default  | [modules/hal/espressif/zephyr/Kconfig:63](<../../modules/hal/espressif/zephyr/Kconfig#L63>)                                                                                |
|   bool | `CONFIG_XTENSA` (h)                                          |                             y | selected | `SOC_SERIES_ESP32 && SOC_FAMILY_ESPRESSIF_ESP32`                                                                                                                           |
|   bool | `CONFIG_ZEPHYR_CMSIS_6_MODULE` (h)                           |                             y | default  | [Kconfig/Kconfig.modules:11](<../Kconfig/Kconfig.modules#L11>)                                                                                                             |
|   bool | `CONFIG_ZEPHYR_HAL_ESPRESSIF_MODULE` (h)                     |                             y | default  | [Kconfig/Kconfig.modules:17](<../Kconfig/Kconfig.modules#L17>)                                                                                                             |
|   bool | `CONFIG_ZEPHYR_HAL_STM32_MODULE` (h)                         |                             y | default  | [Kconfig/Kconfig.modules:24](<../Kconfig/Kconfig.modules#L24>)                                                                                                             |
|   bool | `CONFIG_ZEPHYR_NODE_MODULE` (h)                              |                             y | default  | [Kconfig/Kconfig.modules:5](<../Kconfig/Kconfig.modules#L5>)                                                                                                               |
|   bool | `CONFIG_ZEPHYR_PICOLIBC_MODULE` (h)                          |                             y | default  | [Kconfig/Kconfig.modules:32](<../Kconfig/Kconfig.modules#L32>)                                                                                                             |
|    int | `CONFIG_portNUM_PROCESSORS` (h)                              |                             2 | default  | [modules/hal/espressif/zephyr/Kconfig:167](<../../modules/hal/espressif/zephyr/Kconfig#L167>)                                                                              |

## Unset symbols

    # CONFIG_ACPI is not set
    # CONFIG_ADC is not set
    # CONFIG_APPLICATION_DEFINED_SYSCALL is not set
    # CONFIG_ASSERT is not set
    # CONFIG_ASSERT_NO_COND_INFO is not set
    # CONFIG_ASSERT_NO_FILE_INFO is not set
    # CONFIG_ASSERT_NO_MSG_INFO is not set
    # CONFIG_ASSERT_ON_ERRORS is not set
    # CONFIG_ASSERT_TEST is not set
    # CONFIG_ASSERT_VERBOSE is not set
    # CONFIG_AUDIO is not set
    # CONFIG_AUXDISPLAY is not set
    # CONFIG_BASE64 is not set
    # CONFIG_BBRAM is not set
    # CONFIG_BIOMETRICS is not set
    # CONFIG_BOOTARGS is not set
    # CONFIG_BOOTLOADER_BOSSA is not set
    # CONFIG_BOOTLOADER_MCUBOOT is not set
    # CONFIG_BOOTLOADER_REGION_PROTECTION_ENABLE is not set
    # CONFIG_BOOTLOADER_VDDSDIO_BOOST_1_8V is not set
    # CONFIG_BOOT_CLEAR_SCREEN is not set
    # CONFIG_BOOT_FDT is not set
    # CONFIG_BT is not set
    # CONFIG_BUILD_ALIGN_LMA is not set
    # CONFIG_BUILD_ONLY_NO_BLOBS is not set
    # CONFIG_BUILD_OUTPUT_COMPRESS_DEBUG_SECTIONS is not set
    # CONFIG_BUILD_OUTPUT_EXE is not set
    # CONFIG_BUILD_OUTPUT_HEX is not set
    # CONFIG_BUILD_OUTPUT_HEX_GAP_FILL is not set
    # CONFIG_BUILD_OUTPUT_INFO_HEADER is not set
    # CONFIG_BUILD_OUTPUT_META is not set
    # CONFIG_BUILD_OUTPUT_MOT is not set
    # CONFIG_BUILD_OUTPUT_S19 is not set
    # CONFIG_BUILD_OUTPUT_S19_GAP_FILL is not set
    # CONFIG_BUILD_OUTPUT_STRIPPED is not set
    # CONFIG_BUILD_OUTPUT_UF2 is not set
    # CONFIG_BUILD_OUTPUT_VERILOG is not set
    # CONFIG_BUZZER is not set
    # CONFIG_CACHE is not set
    # CONFIG_CACHE_DOUBLEMAP is not set
    # CONFIG_CALLGRAPH_INFO is not set
    # CONFIG_CAN is not set
    # CONFIG_CBPRINTF_FP_A_SUPPORT is not set
    # CONFIG_CBPRINTF_FP_SUPPORT is not set
    # CONFIG_CBPRINTF_LIBC_SUBSTS is not set
    # CONFIG_CBPRINTF_NANO is not set
    # CONFIG_CBPRINTF_PACKAGE_LONGDOUBLE is not set
    # CONFIG_CBPRINTF_REDUCED_INTEGRAL is not set
    # CONFIG_CBPRINTF_STATIC_PACKAGE_CHECK_ALIGNMENT is not set
    # CONFIG_CHARACTER_FRAMEBUFFER is not set
    # CONFIG_CHARGER is not set
    # CONFIG_CLEANUP_INTERMEDIATE_FILES is not set
    # CONFIG_CLOCK_CONTROL_ESP32_RTC_CLK_SRC_EXT_CRYS is not set
    # CONFIG_CLOCK_CONTROL_ESP32_RTC_CLK_SRC_EXT_OSC is not set
    # CONFIG_CLOCK_CONTROL_ESP32_RTC_CLK_SRC_INT_8MD256 is not set
    # CONFIG_CLOCK_CONTROL_FIXED_RATE_CLOCK is not set
    # CONFIG_CLOCK_MONITOR is not set
    # CONFIG_COBS is not set
    # CONFIG_CODE_DATA_RELOCATION is not set
    # CONFIG_CODING_GUIDELINE_CHECK is not set
    # CONFIG_COMMON_LIBC_ASCTIME_R is not set
    # CONFIG_COMMON_LIBC_CTIME_R is not set
    # CONFIG_COMMON_LIBC_REMOVE is not set
    # CONFIG_COMPARATOR is not set
    # CONFIG_COMPILER_CODEGEN_VLIW_DISABLED is not set
    # CONFIG_COMPILER_CODEGEN_VLIW_ENABLED is not set
    # CONFIG_COMPILER_FREESTANDING is not set
    # CONFIG_COMPILER_OPT is not set
    # CONFIG_COMPILER_SAVE_TEMPS is not set
    # CONFIG_COMPILER_WARNINGS_AS_ERRORS is not set
    # CONFIG_CONSOLE_HANDLER is not set
    # CONFIG_CONSOLE_SUBSYS is not set
    # CONFIG_COREDUMP_DEVICE is not set
    # CONFIG_COUNTER is not set
    # CONFIG_CPP is not set
    # CONFIG_CPU_FREQ is not set
    # CONFIG_CPU_LOAD is not set
    # CONFIG_CPU_LOAD_METRIC is not set
    # CONFIG_CRC is not set
    # CONFIG_CRC_DRIVER is not set
    # CONFIG_CRYPTO is not set
    # CONFIG_CSPRNG_NEEDED is not set
    # CONFIG_CS_TRACE_DEFMT is not set
    # CONFIG_DAC is not set
    # CONFIG_DAI is not set
    # CONFIG_DALI is not set
    # CONFIG_DAP is not set
    # CONFIG_DEBUG is not set
    # CONFIG_DEBUG_COREDUMP is not set
    # CONFIG_DEBUG_DRIVER is not set
    # CONFIG_DEBUG_OPTIMIZATIONS is not set
    # CONFIG_DEBUG_THREAD_INFO is not set
    # CONFIG_DEPRECATED_KCONFIGS_AS_ERRORS is not set
    # CONFIG_DEPRECATION_TEST is not set
    # CONFIG_DEVICE_DEINIT_SUPPORT is not set
    # CONFIG_DEVICE_DEPS is not set
    # CONFIG_DEVICE_DT_METADATA is not set
    # CONFIG_DEVICE_MUTABLE is not set
    # CONFIG_DISK_ACCESS is not set
    # CONFIG_DISK_DRIVERS is not set
    # CONFIG_DISPLAY is not set
    # CONFIG_DMA is not set
    # CONFIG_DP_DRIVER is not set
    # CONFIG_DSP is not set
    # CONFIG_DYNAMIC_THREAD is not set
    # CONFIG_EC_HOST_CMD is not set
    # CONFIG_EDAC is not set
    # CONFIG_EEPROM is not set
    # CONFIG_EFI_CONSOLE is not set
    # CONFIG_EMIT_ALL_SYSCALLS is not set
    # CONFIG_EMUL is not set
    # CONFIG_ENTROPY_GENERATOR is not set
    # CONFIG_ESP32_EFUSE_VIRTUAL is not set
    # CONFIG_ESP32_ULP_COPROC_ENABLED is not set
    # CONFIG_ESP32_UNIVERSAL_MAC_ADDRESSES_TWO is not set
    # CONFIG_ESP32_USE_UNSUPPORTED_REVISION is not set
    # CONFIG_ESPI is not set
    # CONFIG_ESPRESSIF_QEMU is not set
    # CONFIG_ESPTOOLPY_AFTER_NORESET is not set
    # CONFIG_ESPTOOLPY_BEFORE_NORESET is not set
    # CONFIG_ESPTOOLPY_FLASHFREQ_20M is not set
    # CONFIG_ESPTOOLPY_FLASHFREQ_26M is not set
    # CONFIG_ESPTOOLPY_FLASHFREQ_48M is not set
    # CONFIG_ESPTOOLPY_FLASHFREQ_60M is not set
    # CONFIG_ESPTOOLPY_FLASHFREQ_80M is not set
    # CONFIG_ESPTOOLPY_FLASHMODE_DOUT is not set
    # CONFIG_ESPTOOLPY_FLASHMODE_QIO is not set
    # CONFIG_ESPTOOLPY_FLASHMODE_QOUT is not set
    # CONFIG_ESPTOOLPY_FLASHSIZE_128MB is not set
    # CONFIG_ESPTOOLPY_FLASHSIZE_16MB is not set
    # CONFIG_ESPTOOLPY_FLASHSIZE_1MB is not set
    # CONFIG_ESPTOOLPY_FLASHSIZE_32MB is not set
    # CONFIG_ESPTOOLPY_FLASHSIZE_4MB is not set
    # CONFIG_ESPTOOLPY_FLASHSIZE_64MB is not set
    # CONFIG_ESPTOOLPY_FLASHSIZE_8MB is not set
    # CONFIG_ESPTOOLPY_HEADER_FLASHSIZE_UPDATE is not set
    # CONFIG_ESP_SLEEP_MSPI_NEED_ALL_IO_PU is not set
    # CONFIG_ESP_SPIRAM is not set
    # CONFIG_EVENTFD is not set
    # CONFIG_EVENTS is not set
    # CONFIG_EXCEPTION_DUMP_HOOK is not set
    # CONFIG_EXTERNAL_LIBC is not set
    # CONFIG_FIDO2 is not set
    # CONFIG_FILE_SYSTEM is not set
    # CONFIG_FILE_SYSTEM_LIB_LINK is not set
    # CONFIG_FLASH is not set
    # CONFIG_FORCE_COVERAGE is not set
    # CONFIG_FORCE_NO_ASSERT is not set
    # CONFIG_FORTIFY_SOURCE_NONE is not set
    # CONFIG_FORTIFY_SOURCE_RUN_TIME is not set
    # CONFIG_FPGA is not set
    # CONFIG_FPU is not set
    # CONFIG_FRAME_POINTER is not set
    # CONFIG_FUEL_GAUGE is not set
    # CONFIG_GDBSTUB is not set
    # CONFIG_GEN_IRQ_VECTOR_TABLE is not set
    # CONFIG_GEN_SW_ISR_TABLE_SWITCH is not set
    # CONFIG_GETOPT_LONG is not set
    # CONFIG_GNSS is not set
    # CONFIG_GNSS_RTK is not set
    # CONFIG_GNU_C_EXTENSIONS is not set
    # CONFIG_GPIO_ENABLE_DISABLE_INTERRUPT is not set
    # CONFIG_GPIO_GET_CONFIG is not set
    # CONFIG_GPIO_GET_DIRECTION is not set
    # CONFIG_GPIO_HOGS is not set
    # CONFIG_HAPTICS is not set
    # CONFIG_HAS_MEC5_HAL is not set
    # CONFIG_HAS_MEC_HAL is not set
    # CONFIG_HAS_MPFS_HAL is not set
    # CONFIG_HAS_TELINK_DRIVERS is not set
    # CONFIG_HAVE_CUSTOM_LINKER_SCRIPT is not set
    # CONFIG_HEAP_MEM_POOL_IGNORE_MIN is not set
    # CONFIG_HWINFO is not set
    # CONFIG_HWSPINLOCK is not set
    # CONFIG_I2C is not set
    # CONFIG_I2S is not set
    # CONFIG_I3C is not set
    # CONFIG_INIT_STACKS is not set
    # CONFIG_INPUT is not set
    # CONFIG_INSTRUMENTATION is not set
    # CONFIG_INTC_ESP32_DECISIONS_LOG is not set
    # CONFIG_IPC_SERVICE is not set
    # CONFIG_IPM is not set
    # CONFIG_IPM_CONSOLE_RECEIVER is not set
    # CONFIG_IPM_CONSOLE_SENDER is not set
    # CONFIG_IS_BOOTLOADER is not set
    # CONFIG_JSON_LIBRARY is not set
    # CONFIG_JWT is not set
    # CONFIG_LED is not set
    # CONFIG_LED_STRIP is not set
    # CONFIG_LEGACY_GENERATED_INCLUDE_PATH is not set
    # CONFIG_LIBC_ALLOW_LESS_THAN_64BIT_TIME is not set
    # CONFIG_LIN is not set
    # CONFIG_LINKER_ORPHAN_SECTION_ERROR is not set
    # CONFIG_LINKER_ORPHAN_SECTION_PLACE is not set
    # CONFIG_LINKER_USE_BOOT_SECTION is not set
    # CONFIG_LLEXT is not set
    # CONFIG_LLEXT_EDK is not set
    # CONFIG_LOG is not set
    # CONFIG_LOG_OUTPUT is not set
    # CONFIG_LORA is not set
    # CONFIG_LVGL is not set
    # CONFIG_MAKEFILE_EXPORTS is not set
    # CONFIG_MBOX is not set
    # CONFIG_MCTP is not set
    # CONFIG_MCUBOOT_BOOTUTIL_LIB is not set
    # CONFIG_MDIO is not set
    # CONFIG_MEMC is not set
    # CONFIG_MEM_ATTR is not set
    # CONFIG_MEM_SLAB_POINTER_VALIDATE is not set
    # CONFIG_MEM_SLAB_TRACE_MAX_UTILIZATION is not set
    # CONFIG_MFD is not set
    # CONFIG_MIDI2_UMP_STREAM_RESPONDER is not set
    # CONFIG_MINIMAL_LIBC is not set
    # CONFIG_MIN_HEAP is not set
    # CONFIG_MIPI_DBI is not set
    # CONFIG_MIPI_DSI is not set
    # CONFIG_MIPI_STP_DECODER is not set
    # CONFIG_MIPI_SYST_LIB is not set
    # CONFIG_MISRA_SANE is not set
    # CONFIG_MMC_STACK is not set
    # CONFIG_MM_DRV is not set
    # CONFIG_MODBUS is not set
    # CONFIG_MODEM is not set
    # CONFIG_MODEM_MODULES is not set
    # CONFIG_MODULES is not set
    # CONFIG_MPIPE is not set
    # CONFIG_MPSC_PBUF is not set
    # CONFIG_MSPI is not set
    # CONFIG_MULTI_HEAP is not set
    # CONFIG_MULTI_LEVEL_INTERRUPTS is not set
    # CONFIG_MUX is not set
    # CONFIG_NETWORKING is not set
    # CONFIG_NET_BUF is not set
    # CONFIG_NET_DRIVERS is not set
    # CONFIG_NODE_PAYLOAD_FAHRENHEIT is not set
    # CONFIG_NOINIT_SNIPPET_FIRST is not set
    # CONFIG_NONZERO_SPINLOCK_SIZE is not set
    # CONFIG_NO_OPTIMIZATIONS is not set
    # CONFIG_NO_RUNTIME_CHECKS is not set
    # CONFIG_NVMEM is not set
    # CONFIG_OBJ_CORE is not set
    # CONFIG_OPAMP is not set
    # CONFIG_OPENAMP_RSC_TABLE is not set
    # CONFIG_OSDP is not set
    # CONFIG_OTP is not set
    # CONFIG_OUTPUT_DISASSEMBLY is not set
    # CONFIG_OUTPUT_SYMBOLS is not set
    # CONFIG_OVERRIDE_FRAME_POINTER_DEFAULT is not set
    # CONFIG_PCIE is not set
    # CONFIG_PCIE_ENDPOINT is not set
    # CONFIG_PECI is not set
    # CONFIG_PICOLIBC_IO_FLOAT is not set
    # CONFIG_PICOLIBC_MODULE is not set
    # CONFIG_PICOLIBC_USE_MODULE is not set
    # CONFIG_PINCTRL_DYNAMIC is not set
    # CONFIG_PINCTRL_KEEP_SLEEP_STATE is not set
    # CONFIG_PINCTRL_MCHP_COMMON is not set
    # CONFIG_PINCTRL_NPCX_EX is not set
    # CONFIG_PM is not set
    # CONFIG_PM_CPU_OPS is not set
    # CONFIG_PM_DEVICE is not set
    # CONFIG_PM_POLICY_LATENCY_STANDALONE is not set
    # CONFIG_POLL is not set
    # CONFIG_POSIX_AEP_CHOICE_BASE is not set
    # CONFIG_POSIX_AEP_CHOICE_NETAPP is not set
    # CONFIG_POSIX_AEP_CHOICE_NONE is not set
    # CONFIG_POSIX_AEP_CHOICE_PSE51 is not set
    # CONFIG_POSIX_AEP_CHOICE_PSE52 is not set
    # CONFIG_POSIX_AEP_CHOICE_PSE53 is not set
    # CONFIG_POSIX_API is not set
    # CONFIG_POSIX_SYSTEM_INTERFACES is not set
    # CONFIG_POWEROFF is not set
    # CONFIG_POWER_DOMAIN is not set
    # CONFIG_PRECISION_TIMING is not set
    # CONFIG_PRINTK_SYNC is not set
    # CONFIG_PROFILING is not set
    # CONFIG_PS2 is not set
    # CONFIG_PSI5 is not set
    # CONFIG_PTP_CLOCK is not set
    # CONFIG_PULSE_IO is not set
    # CONFIG_PWM is not set
    # CONFIG_RAM_CONSOLE is not set
    # CONFIG_REBOOT is not set
    # CONFIG_REGULATOR is not set
    # CONFIG_REQUIRES_FLOAT_PRINTF is not set
    # CONFIG_REQUIRES_FULL_LIBC is not set
    # CONFIG_RESET is not set
    # CONFIG_RESET_ON_FATAL_ERROR is not set
    # CONFIG_RETAINED_MEM is not set
    # CONFIG_RING_BUFFER is not set
    # CONFIG_RING_BUFFER_LARGE is not set
    # CONFIG_RPMSG_SERVICE is not set
    # CONFIG_RTC is not set
    # CONFIG_RTIO is not set
    # CONFIG_SCHED_DEADLINE is not set
    # CONFIG_SCHED_MULTIQ is not set
    # CONFIG_SCHED_SCALABLE is not set
    # CONFIG_SCOPE_CLEANUP_HELPERS is not set
    # CONFIG_SDHC is not set
    # CONFIG_SDIO_STACK is not set
    # CONFIG_SDMMC_STACK is not set
    # CONFIG_SECURE_STORAGE is not set
    # CONFIG_SEMIHOST is not set
    # CONFIG_SENSOR is not set
    # CONFIG_SENT is not set
    # CONFIG_SETTINGS is not set
    # CONFIG_SHARED_INTERRUPTS is not set
    # CONFIG_SHARED_MULTI_HEAP is not set
    # CONFIG_SHELL is not set
    # CONFIG_SIMPLIFIED_EXCEPTION_CODES is not set
    # CONFIG_SIMULATOR_XTENSA is not set
    # CONFIG_SIZE_OPTIMIZATIONS_AGGRESSIVE is not set
    # CONFIG_SMBUS is not set
    # CONFIG_SMF is not set
    # CONFIG_SMP is not set
    # CONFIG_SPEED_OPTIMIZATIONS is not set
    # CONFIG_SPI is not set
    # CONFIG_SPI_FLASH_SUPPORT_BOYA_CHIP is not set
    # CONFIG_SPI_FLASH_SUPPORT_TH_CHIP is not set
    # CONFIG_SPSC_PBUF is not set
    # CONFIG_STACK_GROWS_UP is not set
    # CONFIG_STACK_SENTINEL is not set
    # CONFIG_STACK_USAGE is not set
    # CONFIG_STATIC_INIT_GNU is not set
    # CONFIG_STATS is not set
    # CONFIG_STD_C23 is not set
    # CONFIG_STEPPER is not set
    # CONFIG_STREAM_FLASH is not set
    # CONFIG_SYMTAB is not set
    # CONFIG_SYSCON is not set
    # CONFIG_SYSTEM_CLOCK_HW_CYCLES_PER_SEC_RUNTIME_UPDATE is not set
    # CONFIG_SYSTEM_CLOCK_SLOPPY_IDLE is not set
    # CONFIG_SYSTEM_TIMER_RESET_BY_LPM is not set
    # CONFIG_SYSTEM_WORKQUEUE_NO_YIELD is not set
    # CONFIG_SYS_HASH_FUNC32 is not set
    # CONFIG_SYS_HASH_MAP is not set
    # CONFIG_SYS_HEAP_AUTO is not set
    # CONFIG_SYS_HEAP_BIG_ONLY is not set
    # CONFIG_SYS_HEAP_HARDENING_EXTREME is not set
    # CONFIG_SYS_HEAP_HARDENING_FULL is not set
    # CONFIG_SYS_HEAP_HARDENING_MODERATE is not set
    # CONFIG_SYS_HEAP_HARDENING_NONE is not set
    # CONFIG_SYS_HEAP_INFO is not set
    # CONFIG_SYS_HEAP_KASAN is not set
    # CONFIG_SYS_HEAP_LISTENER is not set
    # CONFIG_SYS_HEAP_RUNTIME_STATS is not set
    # CONFIG_SYS_HEAP_STATS_LOGGING is not set
    # CONFIG_SYS_HEAP_STRESS is not set
    # CONFIG_SYS_HEAP_VALIDATE is not set
    # CONFIG_SYS_MEM_BLOCKS is not set
    # CONFIG_TASK_WDT is not set
    # CONFIG_TEE is not set
    # CONFIG_TEST is not set
    # CONFIG_TEST_RANDOM_GENERATOR is not set
    # CONFIG_TEST_USERSPACE is not set
    # CONFIG_THREAD_ANALYZER is not set
    # CONFIG_THREAD_CUSTOM_DATA is not set
    # CONFIG_THREAD_MONITOR is not set
    # CONFIG_THREAD_NAME is not set
    # CONFIG_THREAD_RUNTIME_STACK_SAFETY is not set
    # CONFIG_THREAD_RUNTIME_STATS is not set
    # CONFIG_TIMEAWARE_GPIO is not set
    # CONFIG_TIMEOUT_BACKEND_BUCKET is not set
    # CONFIG_TIMEOUT_BACKEND_MINHEAP is not set
    # CONFIG_TIMEOUT_BACKEND_SKIPLIST is not set
    # CONFIG_TIMEOUT_BACKEND_WHEEL is not set
    # CONFIG_TIMER_OBSERVER is not set
    # CONFIG_TIMER_READS_ITS_FREQUENCY_AT_RUNTIME is not set
    # CONFIG_TIMESLICE_PER_THREAD is not set
    # CONFIG_TIMING_FUNCTIONS is not set
    # CONFIG_TRACING is not set
    # CONFIG_UAOL is not set
    # CONFIG_UART_ASYNC_RX_HELPER is not set
    # CONFIG_UART_CONSOLE_DEBUG_SERVER_HOOKS is not set
    # CONFIG_UART_CONSOLE_MCUMGR is not set
    # CONFIG_UART_DRV_CMD is not set
    # CONFIG_UART_INTERRUPT_DRIVEN is not set
    # CONFIG_UART_LINE_CTRL is not set
    # CONFIG_UART_MCUMGR is not set
    # CONFIG_UART_NPCX_FIFO_EX is not set
    # CONFIG_UART_WIDE_DATA is not set
    # CONFIG_UBSAN is not set
    # CONFIG_UDC_DRIVER is not set
    # CONFIG_UHC_DRIVER is not set
    # CONFIG_USBC_PPC_DRIVER is not set
    # CONFIG_USBC_STACK is not set
    # CONFIG_USBC_TCPC_DRIVER is not set
    # CONFIG_USBC_VBUS_DRIVER is not set
    # CONFIG_USB_BC12 is not set
    # CONFIG_USB_DEVICE_DRIVER is not set
    # CONFIG_USB_DEVICE_STACK is not set
    # CONFIG_USB_DEVICE_STACK_NEXT is not set
    # CONFIG_USB_HOST_STACK is not set
    # CONFIG_USE_DT_CODE_PARTITION is not set
    # CONFIG_UTF8 is not set
    # CONFIG_UUID is not set
    # CONFIG_UVB is not set
    # CONFIG_VIDEO is not set
    # CONFIG_VIDEO_DRIVERS is not set
    # CONFIG_VIRTIO is not set
    # CONFIG_VIRTUALIZATION is not set
    # CONFIG_W1 is not set
    # CONFIG_WAITQ_SCALABLE is not set
    # CONFIG_WARN_EXPERIMENTAL is not set
    # CONFIG_WATCHDOG is not set
    # CONFIG_WIFI is not set
    # CONFIG_WIFI_NM_WPA_SUPPLICANT is not set
    # CONFIG_WINSTREAM is not set
    # CONFIG_WORKQUEUE_WORK_TIMEOUT is not set
    # CONFIG_WUC is not set
    # CONFIG_XIP is not set
    # CONFIG_XTENSA_BREAK_ON_UNRECOVERABLE_EXCEPTIONS is not set
    # CONFIG_XTENSA_FATAL_BREADCRUMB is not set
    # CONFIG_XTENSA_INTERRUPT_NONPREEMPTABLE is not set
    # CONFIG_XTENSA_MORE_SPIN_RELAX_NOPS is not set
    # CONFIG_XTENSA_RESET_VECTOR is not set
    # CONFIG_XTENSA_SMALL_VECTOR_TABLE_ENTRY is not set
    # CONFIG_XTENSA_USE_CORE_CRT1 is not set
    # CONFIG_ZBUS_ASSERT_MOCK is not set
    # CONFIG_ZBUS_ASYNC_LISTENER is not set
    # CONFIG_ZBUS_CHANNEL_ID is not set
    # CONFIG_ZBUS_CHANNEL_NAME is not set
    # CONFIG_ZBUS_CHANNEL_PUBLISH_STATS is not set
    # CONFIG_ZBUS_MSG_SUBSCRIBER is not set
    # CONFIG_ZBUS_OBSERVER_NAME is not set
    # CONFIG_ZBUS_PROXY_AGENT is not set
    # CONFIG_ZBUS_RUNTIME_CHANNEL_REGISTRATION is not set
    # CONFIG_ZBUS_RUNTIME_OBSERVERS is not set
    # CONFIG_ZMS is not set
    # CONFIG_ZTEST is not set
    # CONFIG_ZTEST_BENCHMARK is not set
    # CONFIG_ZTEST_MOCKING is not set
    # CONFIG_ZTRESS is not set
    # CONFIG_ZVFS is not set
    # CONFIG_ZVFS_OPEN_IGNORE_MIN is not set
