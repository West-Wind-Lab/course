
## Visible symbols

|   Type | Name                                           |                     Value |  Source  | Location                                                                                                                                                                         |
|-------:|:-----------------------------------------------|--------------------------:|:--------:|:---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|    int | `CONFIG_APPLICATION_INIT_PRIORITY`             |                        90 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig.device:80](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig.device#L80>)                                                         |
|    int | `CONFIG_ARCH_DEVICE_STATE_ALIGN`               |                         4 | default  | [opt/zephyrproject/zephyr/arch/Kconfig:675](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L675>)                                                                         |
|    int | `CONFIG_ARCH_IRQ_VECTOR_TABLE_ALIGN`           |                         4 | default  | [opt/zephyrproject/zephyr/arch/Kconfig:665](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L665>)                                                                         |
|   bool | `CONFIG_ARCH_LOG_LEVEL_DEFAULT`                |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|    int | `CONFIG_ARCH_SW_ISR_TABLE_ALIGN`               |                         4 | default  | [opt/zephyrproject/zephyr/arch/Kconfig:738](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L738>)                                                                         |
|   bool | `CONFIG_ARM_MPU`                               |                         y | assigned | [opt/zephyrproject/zephyr/boards/st/nucleo\_f401re/nucleo\_f401re\_defconfig:4](<../../../../../opt/zephyrproject/zephyr/boards/st/nucleo_f401re/nucleo_f401re_defconfig#L4>)    |
|    int | `CONFIG_ASSERT_LEVEL`                          |                         2 | default  | [opt/zephyrproject/zephyr/subsys/debug/zassert/Kconfig:17](<../../../../../opt/zephyrproject/zephyr/subsys/debug/zassert/Kconfig#L17>)                                           |
| string | `CONFIG_BOOT_BANNER_STRING`                    | "Booting Zephyr OS build" | default  | [opt/zephyrproject/zephyr/lib/os/Kconfig:162](<../../../../../opt/zephyrproject/zephyr/lib/os/Kconfig#L162>)                                                                     |
|   bool | `CONFIG_BOOT_BANNER`                           |                         y | default  | [opt/zephyrproject/zephyr/lib/os/Kconfig:154](<../../../../../opt/zephyrproject/zephyr/lib/os/Kconfig#L154>)                                                                     |
|    int | `CONFIG_BOOT_DELAY`                            |                         0 | default  | [opt/zephyrproject/zephyr/lib/os/Kconfig:169](<../../../../../opt/zephyrproject/zephyr/lib/os/Kconfig#L169>)                                                                     |
|    hex | `CONFIG_BUILD_GAP_FILL_PATTERN`                |                      0xFF | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:760](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L760>)                                                                     |
|   bool | `CONFIG_BUILD_OUTPUT_BIN`                      |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:783](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L783>)                                                                     |
|   bool | `CONFIG_BUILD_OUTPUT_HEX`                      |                         y | selected | `SOC_FAMILY_STM32`                                                                                                                                                               |
|   bool | `CONFIG_BUILD_OUTPUT_STRIP_PATHS`              |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:989](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L989>)                                                                     |
|   bool | `CONFIG_CBPRINTF_COMPLETE`                     |                         y | default  | [opt/zephyrproject/zephyr/lib/os/Kconfig.cbprintf:6](<../../../../../opt/zephyrproject/zephyr/lib/os/Kconfig.cbprintf#L6>)                                                       |
|   bool | `CONFIG_CBPRINTF_CONVERT_CHECK_PTR`            |                         y | default  | [opt/zephyrproject/zephyr/lib/os/Kconfig.cbprintf:170](<../../../../../opt/zephyrproject/zephyr/lib/os/Kconfig.cbprintf#L170>)                                                   |
|   bool | `CONFIG_CBPRINTF_FULL_INTEGRAL`                |                         y | default  | [opt/zephyrproject/zephyr/lib/os/Kconfig.cbprintf:29](<../../../../../opt/zephyrproject/zephyr/lib/os/Kconfig.cbprintf#L29>)                                                     |
|   bool | `CONFIG_CBPRINTF_PACKAGE_LOG_LEVEL_DEFAULT`    |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|   bool | `CONFIG_CHECK_INIT_PRIORITIES`                 |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:1003](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L1003>)                                                                   |
|    int | `CONFIG_CLOCK_CONTROL_INIT_PRIORITY`           |                         1 | default  | [opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig:131](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig#L131>)                                     |
|   bool | `CONFIG_CLOCK_CONTROL_LOG_LEVEL_DEFAULT`       |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|   bool | `CONFIG_CLOCK_CONTROL_NRF_ONOFF`               |                         y | default  | [opt/zephyrproject/zephyr/drivers/clock\_control/Kconfig.nrf:15](<../../../../../opt/zephyrproject/zephyr/drivers/clock_control/Kconfig.nrf#L15>)                                |
|   bool | `CONFIG_CLOCK_CONTROL_STM32_CUBE`              |                         y | default  | [opt/zephyrproject/zephyr/drivers/clock\_control/Kconfig.stm32:11](<../../../../../opt/zephyrproject/zephyr/drivers/clock_control/Kconfig.stm32#L11>)                            |
|   bool | `CONFIG_CLOCK_CONTROL`                         |                         y | default  | [opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig:18](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig#L18>)                                       |
|   bool | `CONFIG_COMMON_LIBC_CALLOC`                    |                         y | default  | [opt/zephyrproject/zephyr/lib/libc/common/Kconfig:88](<../../../../../opt/zephyrproject/zephyr/lib/libc/common/Kconfig#L88>)                                                     |
|    int | `CONFIG_COMMON_LIBC_MALLOC_ARENA_SIZE`         |                        -1 | default  | [opt/zephyrproject/zephyr/lib/libc/common/Kconfig:64](<../../../../../opt/zephyrproject/zephyr/lib/libc/common/Kconfig#L64>)                                                     |
|   bool | `CONFIG_COMMON_LIBC_MALLOC`                    |                         y | implied  | `PICOLIBC && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>`                                                                                                                 |
|   bool | `CONFIG_COMMON_LIBC_REALLOCARRAY`              |                         y | default  | [opt/zephyrproject/zephyr/lib/libc/common/Kconfig:97](<../../../../../opt/zephyrproject/zephyr/lib/libc/common/Kconfig#L97>)                                                     |
|   bool | `CONFIG_COMPILER_CODEGEN_VLIW_AUTO`            |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:636](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L636>)                                                                     |
|   bool | `CONFIG_COMPILER_COLOR_DIAGNOSTICS`            |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:557](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L557>)                                                                     |
|   bool | `CONFIG_COMPILER_ISA_THUMB2`                   |                         y | default  | [opt/zephyrproject/zephyr/arch/arm/core/Kconfig:168](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/Kconfig#L168>)                                                       |
|   bool | `CONFIG_COMPILER_TRACK_MACRO_EXPANSION`        |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:549](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L549>)                                                                     |
|    int | `CONFIG_CONSOLE_INIT_PRIORITY`                 |                        60 | default  | [opt/zephyrproject/zephyr/drivers/console/Kconfig:37](<../../../../../opt/zephyrproject/zephyr/drivers/console/Kconfig#L37>)                                                     |
|    int | `CONFIG_CONSOLE_INPUT_MAX_LINE_LEN`            |                       128 | default  | [opt/zephyrproject/zephyr/drivers/console/Kconfig:16](<../../../../../opt/zephyrproject/zephyr/drivers/console/Kconfig#L16>)                                                     |
|   bool | `CONFIG_CONSOLE`                               |                         y | assigned | [opt/zephyrproject/zephyr/boards/st/nucleo\_f401re/nucleo\_f401re\_defconfig:12](<../../../../../opt/zephyrproject/zephyr/boards/st/nucleo_f401re/nucleo_f401re_defconfig#L12>)  |
|   bool | `CONFIG_CORTEX_M_SYSTICK_64BIT_CYCLE_COUNTER`  |                         y | default  | [opt/zephyrproject/zephyr/drivers/timer/Kconfig.cortex\_m\_systick:32](<../../../../../opt/zephyrproject/zephyr/drivers/timer/Kconfig.cortex_m_systick#L32>)                     |
|    int | `CONFIG_CORTEX_M_SYSTICK_INTERRUPT_PRIORITY`   |                         0 | default  | [opt/zephyrproject/zephyr/drivers/timer/Kconfig.cortex\_m\_systick:47](<../../../../../opt/zephyrproject/zephyr/drivers/timer/Kconfig.cortex_m_systick#L47>)                     |
|   bool | `CONFIG_CORTEX_M_SYSTICK`                      |                         y | default  | [opt/zephyrproject/zephyr/drivers/timer/Kconfig.cortex\_m\_systick:9](<../../../../../opt/zephyrproject/zephyr/drivers/timer/Kconfig.cortex_m_systick#L9>)                       |
| string | `CONFIG_COVERAGE_DUMP_PATH_EXCLUDE`            |                        "" | default  | [opt/zephyrproject/zephyr/subsys/testsuite/Kconfig.coverage:96](<../../../../../opt/zephyrproject/zephyr/subsys/testsuite/Kconfig.coverage#L96>)                                 |
|   bool | `CONFIG_CURRENT_THREAD_USE_TLS`                |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:380](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L380>)                                                                     |
|    int | `CONFIG_CUSTOM_SECTION_MIN_ALIGN_SIZE`         |                        32 | default  | [opt/zephyrproject/zephyr/arch/arm/core/mpu/Kconfig:88](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/mpu/Kconfig#L88>)                                                 |
|   bool | `CONFIG_EARLY_CONSOLE`                         |                         y | default  | [opt/zephyrproject/zephyr/subsys/debug/Kconfig:173](<../../../../../opt/zephyrproject/zephyr/subsys/debug/Kconfig#L173>)                                                         |
|   bool | `CONFIG_ENFORCE_ZEPHYR_STDINT`                 |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:1071](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L1071>)                                                                   |
|   bool | `CONFIG_ERRNO`                                 |                         y | default  | [opt/zephyrproject/zephyr/lib/libc/common/Kconfig:132](<../../../../../opt/zephyrproject/zephyr/lib/libc/common/Kconfig#L132>)                                                   |
|   bool | `CONFIG_EXCEPTION_DEBUG`                       |                         y | default  | [opt/zephyrproject/zephyr/arch/Kconfig:793](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L793>)                                                                         |
|   bool | `CONFIG_EXCEPTION_DUMP`                        |                         y | default  | [opt/zephyrproject/zephyr/arch/common/Kconfig:43](<../../../../../opt/zephyrproject/zephyr/arch/common/Kconfig#L43>)                                                             |
|   bool | `CONFIG_EXTI_STM32`                            |                         y | default  | [opt/zephyrproject/zephyr/drivers/interrupt\_controller/Kconfig.stm32:11](<../../../../../opt/zephyrproject/zephyr/drivers/interrupt_controller/Kconfig.stm32#L11>)              |
|    int | `CONFIG_FAULT_DUMP`                            |                         2 | default  | [opt/zephyrproject/zephyr/arch/arm/core/Kconfig:221](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/Kconfig#L221>)                                                       |
|    hex | `CONFIG_FLASH_BASE_ADDRESS`                    |                 0x8000000 | default  | [opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig:144](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig#L144>)                                     |
|   bool | `CONFIG_FLASH_FILL_GENERIC_IMPLEMENTATION`     |                         y | default  | [opt/zephyrproject/zephyr/drivers/flash/Kconfig:72](<../../../../../opt/zephyrproject/zephyr/drivers/flash/Kconfig#L72>)                                                         |
|    hex | `CONFIG_FLASH_LOAD_OFFSET`                     |                         0 | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:136](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L136>)                                                                     |
|    hex | `CONFIG_FLASH_LOAD_SIZE`                       |                         0 | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:149](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L149>)                                                                     |
|    int | `CONFIG_FLASH_SIZE`                            |                       512 | default  | [opt/zephyrproject/zephyr/arch/Kconfig:352](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L352>)                                                                         |
|   bool | `CONFIG_FORTIFY_SOURCE_COMPILE_TIME`           |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:564](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L564>)                                                                     |
|   bool | `CONFIG_FP16_IEEE`                             |                         y | default  | [opt/zephyrproject/zephyr/arch/arm/core/Kconfig:360](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/Kconfig#L360>)                                                       |
|   bool | `CONFIG_FP16`                                  |                         y | default  | [opt/zephyrproject/zephyr/arch/arm/core/Kconfig:352](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/Kconfig#L352>)                                                       |
|   bool | `CONFIG_GEN_IRQ_VECTOR_TABLE`                  |                         y | default  | [opt/zephyrproject/zephyr/arch/Kconfig:653](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L653>)                                                                         |
|   bool | `CONFIG_GEN_ISR_TABLES`                        |                         y | default  | [opt/zephyrproject/zephyr/arch/arm/core/cortex\_m/Kconfig:329](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/cortex_m/Kconfig#L329>)                                    |
|   bool | `CONFIG_GEN_SW_ISR_TABLE_ARRAY`                |                         y | default  | [opt/zephyrproject/zephyr/arch/Kconfig:711](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L711>)                                                                         |
|   bool | `CONFIG_GEN_SW_ISR_TABLE`                      |                         y | default  | [opt/zephyrproject/zephyr/arch/Kconfig:700](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L700>)                                                                         |
|   bool | `CONFIG_GETOPT`                                |                         y | selected | `POSIX_C_LIB_EXT`                                                                                                                                                                |
|   bool | `CONFIG_GPIO_INTC_STM32`                       |                         y | default  | [opt/zephyrproject/zephyr/drivers/interrupt\_controller/Kconfig.stm32:18](<../../../../../opt/zephyrproject/zephyr/drivers/interrupt_controller/Kconfig.stm32#L18>)              |
|    int | `CONFIG_HEAP_MEM_POOL_SIZE`                    |                         0 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:683](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L683>)                                                                     |
|   bool | `CONFIG_HW_STACK_PROTECTION`                   |                         y | assigned | [opt/zephyrproject/zephyr/boards/st/nucleo\_f401re/nucleo\_f401re\_defconfig:7](<../../../../../opt/zephyrproject/zephyr/boards/st/nucleo_f401re/nucleo_f401re_defconfig#L7>)    |
|    int | `CONFIG_IDLE_STACK_SIZE`                       |                       320 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:158](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L158>)                                                                     |
|   bool | `CONFIG_INIT_STACKS`                           |                         y | selected | `THREAD_ANALYZER && !ARCH_POSIX`                                                                                                                                                 |
|    int | `CONFIG_INTC_INIT_PRIORITY`                    |                        40 | default  | [opt/zephyrproject/zephyr/drivers/interrupt\_controller/Kconfig:45](<../../../../../opt/zephyrproject/zephyr/drivers/interrupt_controller/Kconfig#L45>)                          |
|   bool | `CONFIG_INTC_LOG_LEVEL_DEFAULT`                |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|   bool | `CONFIG_IRQ_VECTOR_TABLE_JUMP_BY_ADDRESS`      |                         y | default  | [opt/zephyrproject/zephyr/arch/Kconfig:683](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L683>)                                                                         |
|    int | `CONFIG_ISR_STACK_SIZE`                        |                      2048 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:168](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L168>)                                                                     |
| string | `CONFIG_KERNEL_BIN_NAME`                       |                  "zephyr" | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:691](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L691>)                                                                     |
| string | `CONFIG_KERNEL_ENTRY`                          |               "\_\_start" | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:244](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L244>)                                                                     |
|    int | `CONFIG_KERNEL_INIT_PRIORITY_DEFAULT`          |                        40 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig.device:66](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig.device#L66>)                                                         |
|    int | `CONFIG_KERNEL_INIT_PRIORITY_DEVICE`           |                        50 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig.device:72](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig.device#L72>)                                                         |
|    int | `CONFIG_KERNEL_INIT_PRIORITY_LIBC`             |                        35 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig.device:58](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig.device#L58>)                                                         |
|    int | `CONFIG_KERNEL_INIT_PRIORITY_OBJECTS`          |                        30 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig.device:50](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig.device#L50>)                                                         |
|   bool | `CONFIG_KERNEL_LOG_LEVEL_DEFAULT`              |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|   bool | `CONFIG_KERNEL_MEM_POOL`                       |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:673](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L673>)                                                                     |
|   bool | `CONFIG_LD_LINKER_TEMPLATE`                    |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:200](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L200>)                                                                     |
|   bool | `CONFIG_LIBGCC_RTLIB`                          |                         y | default  | [opt/zephyrproject/zephyr/lib/runtime/Kconfig:13](<../../../../../opt/zephyrproject/zephyr/lib/runtime/Kconfig#L13>)                                                             |
|    hex | `CONFIG_LINKER_LAST_SECTION_ID_PATTERN`        |                0xE015E015 | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:314](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L314>)                                                                     |
|   bool | `CONFIG_LINKER_LAST_SECTION_ID`                |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:298](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L298>)                                                                     |
|   bool | `CONFIG_LINKER_ORPHAN_SECTION_WARN`            |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:62](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L62>)                                                                       |
|   bool | `CONFIG_LINKER_SORT_BY_ALIGNMENT`              |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:250](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L250>)                                                                     |
|   bool | `CONFIG_LINKER_USE_RELAX`                      |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:330](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L330>)                                                                     |
|   bool | `CONFIG_LOG_BACKEND_FORMAT_TIMESTAMP`          |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting:200](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting#L200>)                               |
|   bool | `CONFIG_LOG_BACKEND_SHOW_COLOR`                |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting:163](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting#L163>)                               |
|   bool | `CONFIG_LOG_BACKEND_SHOW_LEVEL`                |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting:156](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting#L156>)                               |
|   bool | `CONFIG_LOG_BACKEND_SHOW_TIMESTAMP`            |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting:150](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting#L150>)                               |
|   bool | `CONFIG_LOG_BACKEND_UART_AUTOSTART`            |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/backends/Kconfig.uart:33](<../../../../../opt/zephyrproject/zephyr/subsys/logging/backends/Kconfig.uart#L33>)                           |
|    int | `CONFIG_LOG_BACKEND_UART_BUFFER_SIZE`          |                         1 | default  | [opt/zephyrproject/zephyr/subsys/logging/backends/Kconfig.uart:22](<../../../../../opt/zephyrproject/zephyr/subsys/logging/backends/Kconfig.uart#L22>)                           |
|   bool | `CONFIG_LOG_BACKEND_UART_OUTPUT_TEXT`          |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_format\_config:6](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_format_config#L6>) |
|   bool | `CONFIG_LOG_BACKEND_UART`                      |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/backends/Kconfig.uart:7](<../../../../../opt/zephyrproject/zephyr/subsys/logging/backends/Kconfig.uart#L7>)                             |
|    int | `CONFIG_LOG_BUFFER_SIZE`                       |                      1024 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing:127](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing#L127>)                               |
|    int | `CONFIG_LOG_CORE_INIT_PRIORITY`                |                         0 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig:18](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig#L18>)                                                       |
|    int | `CONFIG_LOG_DEFAULT_LEVEL`                     |                         4 | assigned | [videos/06-kconfig/code/switches/debug.conf:3](<../../../../videos/06-kconfig/code/switches/debug.conf#L3>)                                                                      |
| string | `CONFIG_LOG_DOMAIN_NAME`                       |                        "" | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.misc:124](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.misc#L124>)                                           |
|    int | `CONFIG_LOG_FAILURE_REPORT_PERIOD`             |                      1000 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.misc:115](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.misc#L115>)                                           |
|    int | `CONFIG_LOG_FLUSH_SLEEP_US`                    |                     10000 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.mode:85](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.mode#L85>)                                             |
|   bool | `CONFIG_LOG_FUNC_NAME_PREFIX_DBG`              |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting:20](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting#L20>)                                 |
|    int | `CONFIG_LOG_MAX_LEVEL`                         |                         4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.filtering:71](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.filtering#L71>)                                   |
|   bool | `CONFIG_LOG_MODE_DEFERRED`                     |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.mode:9](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.mode#L9>)                                               |
|   bool | `CONFIG_LOG_MODE_OVERFLOW`                     |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing:23](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing#L23>)                                 |
|   bool | `CONFIG_LOG_OUTPUT_FORMAT_TIME_TIMESTAMP`      |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting:207](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting#L207>)                               |
|   bool | `CONFIG_LOG_OUTPUT`                            |                         y | selected | `LOG_BACKEND_UART_OUTPUT_TEXT && <choice LOG_BACKEND_UART_OUTPUT>`                                                                                                               |
|    int | `CONFIG_LOG_OVERRIDE_LEVEL`                    |                         0 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.filtering:54](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.filtering#L54>)                                   |
|   bool | `CONFIG_LOG_PRINTK`                            |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing:10](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing#L10>)                                 |
|    int | `CONFIG_LOG_PROCESS_THREAD_SLEEP_MS`           |                      1000 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing:77](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing#L77>)                                 |
|    int | `CONFIG_LOG_PROCESS_THREAD_STACK_SIZE`         |                       768 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing:95](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing#L95>)                                 |
|    int | `CONFIG_LOG_PROCESS_THREAD_STARTUP_DELAY_MS`   |                         0 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing:70](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing#L70>)                                 |
|   bool | `CONFIG_LOG_PROCESS_THREAD`                    |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing:59](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing#L59>)                                 |
|    int | `CONFIG_LOG_PROCESS_TRIGGER_THRESHOLD`         |                        10 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing:48](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing#L48>)                                 |
|    int | `CONFIG_LOG_RATELIMIT_INTERVAL_MS`             |                      5000 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig:65](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig#L65>)                                                       |
|   bool | `CONFIG_LOG_RATELIMIT`                         |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig:54](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig#L54>)                                                       |
|   bool | `CONFIG_LOG_SIMPLE_MSG_OPTIMIZE`               |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.misc:31](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.misc#L31>)                                             |
|    int | `CONFIG_LOG_TAG_MAX_LEN`                       |                         0 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting:179](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.formatting#L179>)                               |
|   bool | `CONFIG_LOG_TRACE_SHORT_TIMESTAMP`             |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing:156](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.processing#L156>)                               |
|   bool | `CONFIG_LOG_USE_VLA`                           |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.misc:21](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.misc#L21>)                                             |
|   bool | `CONFIG_LOG`                                   |                         y | assigned | [videos/06-kconfig/code/switches/prj.conf:2](<../../../../videos/06-kconfig/code/switches/prj.conf#L2>)                                                                          |
|    int | `CONFIG_MAIN_STACK_SIZE`                       |                      1024 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:144](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L144>)                                                                     |
|    int | `CONFIG_MAIN_THREAD_PRIORITY`                  |                         0 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:72](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L72>)                                                                       |
|   bool | `CONFIG_MEM_ATTR`                              |                         y | default  | [opt/zephyrproject/zephyr/subsys/mem\_mgmt/Kconfig:8](<../../../../../opt/zephyrproject/zephyr/subsys/mem_mgmt/Kconfig#L8>)                                                      |
|   bool | `CONFIG_MPSC_PBUF`                             |                         y | selected | `LOG_MODE_DEFERRED && <choice LOG_MODE>`                                                                                                                                         |
|   bool | `CONFIG_MPU_LOG_LEVEL_DEFAULT`                 |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|   bool | `CONFIG_MPU_STACK_GUARD`                       |                         y | selected | `ARM_STACK_PROTECTION && !BUILTIN_STACK_GUARD && ARM_MPU && ARM`                                                                                                                 |
|   bool | `CONFIG_MPU`                                   |                         y | selected | `ARM_MPU && CPU_HAS_MPU`                                                                                                                                                         |
|    int | `CONFIG_MP_MAX_NUM_CPUS`                       |                         1 | default  | [opt/zephyrproject/zephyr/kernel/smp/Kconfig:15](<../../../../../opt/zephyrproject/zephyr/kernel/smp/Kconfig#L15>)                                                               |
|   bool | `CONFIG_MULTITHREADING`                        |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:14](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L14>)                                                                       |
|   bool | `CONFIG_NOTIFY`                                |                         y | selected | `ONOFF`                                                                                                                                                                          |
|   bool | `CONFIG_NULL_POINTER_EXCEPTION_DETECTION_NONE` |                         y | default  | [opt/zephyrproject/zephyr/arch/arm/core/cortex\_m/Kconfig:423](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/cortex_m/Kconfig#L423>)                                    |
|    int | `CONFIG_NUM_COOP_PRIORITIES`                   |                        16 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:29](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L29>)                                                                       |
|    int | `CONFIG_NUM_MBOX_ASYNC_MSGS`                   |                        10 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:651](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L651>)                                                                     |
|    int | `CONFIG_NUM_METAIRQ_PRIORITIES`                |                         0 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:112](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L112>)                                                                     |
|    int | `CONFIG_NUM_PREEMPT_PRIORITIES`                |                        15 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:54](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L54>)                                                                       |
|   bool | `CONFIG_ONOFF`                                 |                         y | selected | `CLOCK_CONTROL_NRF_ONOFF && CLOCK_CONTROL`                                                                                                                                       |
|   bool | `CONFIG_OUTPUT_PRINT_MEMORY_USAGE`             |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:739](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L739>)                                                                     |
|   bool | `CONFIG_OUTPUT_STAT`                           |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:697](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L697>)                                                                     |
|   bool | `CONFIG_PICOLIBC_IO_LONG_LONG`                 |                         y | default  | [opt/zephyrproject/zephyr/lib/libc/picolibc/Kconfig:35](<../../../../../opt/zephyrproject/zephyr/lib/libc/picolibc/Kconfig#L35>)                                                 |
|   bool | `CONFIG_PICOLIBC_USE_TOOLCHAIN`                |                         y | default  | [opt/zephyrproject/zephyr/lib/libc/picolibc/Kconfig:9](<../../../../../opt/zephyrproject/zephyr/lib/libc/picolibc/Kconfig#L9>)                                                   |
|   bool | `CONFIG_PICOLIBC`                              |                         y | default  | [opt/zephyrproject/zephyr/lib/libc/Kconfig:81](<../../../../../opt/zephyrproject/zephyr/lib/libc/Kconfig#L81>)                                                                   |
|   bool | `CONFIG_PINCTRL_LOG_LEVEL_DEFAULT`             |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|    int | `CONFIG_PINCTRL_STM32_REMAP_INIT_PRIORITY`     |                         2 | default  | [opt/zephyrproject/zephyr/drivers/pinctrl/Kconfig.stm32:15](<../../../../../opt/zephyrproject/zephyr/drivers/pinctrl/Kconfig.stm32#L15>)                                         |
|   bool | `CONFIG_PINCTRL_STM32`                         |                         y | default  | [opt/zephyrproject/zephyr/drivers/pinctrl/Kconfig.stm32:6](<../../../../../opt/zephyrproject/zephyr/drivers/pinctrl/Kconfig.stm32#L6>)                                           |
|   bool | `CONFIG_PINCTRL`                               |                         y | selected | `UART_STM32 && DT_HAS_ST_STM32_UART_ENABLED && SERIAL`                                                                                                                           |
|   bool | `CONFIG_POSIX_AEP_CHOICE_ZEPHYR`               |                         y | default  | [opt/zephyrproject/zephyr/subsys/portability/posix/Kconfig.profile:23](<../../../../../opt/zephyrproject/zephyr/subsys/portability/posix/Kconfig.profile#L23>)                   |
|   bool | `CONFIG_POSIX_C_LANG_SUPPORT_R`                |                         y | selected | `POSIX_AEP_CHOICE_ZEPHYR && <choice POSIX_AEP_CHOICE>`                                                                                                                           |
|   bool | `CONFIG_POSIX_C_LIB_EXT`                       |                         y | selected | `POSIX_AEP_CHOICE_ZEPHYR && <choice POSIX_AEP_CHOICE>`                                                                                                                           |
|   bool | `CONFIG_PRINTK`                                |                         y | selected | `BOOT_BANNER`                                                                                                                                                                    |
|    int | `CONFIG_PRIORITY_CEILING`                      |                      -128 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:101](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L101>)                                                                     |
|    int | `CONFIG_RESET_INIT_PRIORITY`                   |                        35 | default  | [opt/zephyrproject/zephyr/drivers/reset/Kconfig:21](<../../../../../opt/zephyrproject/zephyr/drivers/reset/Kconfig#L21>)                                                         |
|   bool | `CONFIG_RESET_STM32`                           |                         y | default  | [opt/zephyrproject/zephyr/drivers/reset/Kconfig.stm32:6](<../../../../../opt/zephyrproject/zephyr/drivers/reset/Kconfig.stm32#L6>)                                               |
|   bool | `CONFIG_RESET`                                 |                         y | selected | `UART_STM32 && DT_HAS_ST_STM32_UART_ENABLED && SERIAL`                                                                                                                           |
|    hex | `CONFIG_ROM_END_OFFSET`                        |                         0 | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:185](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L185>)                                                                     |
|    hex | `CONFIG_ROM_START_OFFSET`                      |                         0 | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:169](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L169>)                                                                     |
|   bool | `CONFIG_RUNTIME_ERROR_CHECKS`                  |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:667](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L667>)                                                                     |
|   bool | `CONFIG_SCHED_SIMPLE`                          |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:273](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L273>)                                                                     |
|   bool | `CONFIG_SCHED_THREAD_USAGE_ALL`                |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:480](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L480>)                                                                     |
|   bool | `CONFIG_SCHED_THREAD_USAGE_AUTO_ENABLE`        |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:487](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L487>)                                                                     |
|   bool | `CONFIG_SCHED_THREAD_USAGE`                    |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:462](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L462>)                                                                     |
|    int | `CONFIG_SERIAL_INIT_PRIORITY`                  |                        50 | default  | [opt/zephyrproject/zephyr/drivers/serial/Kconfig:36](<../../../../../opt/zephyrproject/zephyr/drivers/serial/Kconfig#L36>)                                                       |
|   bool | `CONFIG_SERIAL`                                |                         y | assigned | [opt/zephyrproject/zephyr/boards/st/nucleo\_f401re/nucleo\_f401re\_defconfig:9](<../../../../../opt/zephyrproject/zephyr/boards/st/nucleo_f401re/nucleo_f401re_defconfig#L9>)    |
|   bool | `CONFIG_SIZE_OPTIMIZATIONS`                    |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:463](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L463>)                                                                     |
|   bool | `CONFIG_SOC_LOG_LEVEL_DEFAULT`                 |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|    hex | `CONFIG_SRAM_BASE_ADDRESS`                     |                0x20000000 | default  | [opt/zephyrproject/zephyr/arch/Kconfig:319](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L319>)                                                                         |
|   bool | `CONFIG_SRAM_REGION_PERMISSIONS`               |                         y | selected | `ARM_MPU && CPU_HAS_MPU`                                                                                                                                                         |
|    int | `CONFIG_SRAM_SIZE`                             |                        96 | default  | [opt/zephyrproject/zephyr/arch/Kconfig:310](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L310>)                                                                         |
|   bool | `CONFIG_STACK_ALIGN_DOUBLE_WORD`               |                         y | default  | [opt/zephyrproject/zephyr/arch/arm/core/Kconfig:186](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/Kconfig#L186>)                                                       |
|   bool | `CONFIG_STDOUT_CONSOLE`                        |                         y | default  | [opt/zephyrproject/zephyr/lib/libc/Kconfig:173](<../../../../../opt/zephyrproject/zephyr/lib/libc/Kconfig#L173>)                                                                 |
|   bool | `CONFIG_STD_C17`                               |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:384](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L384>)                                                                     |
|   bool | `CONFIG_STM32_BACKUP_PROTECTION`               |                         y | default  | [opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig:166](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig#L166>)                                     |
|   bool | `CONFIG_STM32_FLASH_PREFETCH`                  |                         y | default  | [opt/zephyrproject/zephyr/soc/st/stm32/Kconfig:42](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/Kconfig#L42>)                                                           |
|    int | `CONFIG_SWJ_ANALOG_PRIORITY`                   |                        49 | default  | [opt/zephyrproject/zephyr/soc/st/stm32/common/Kconfig:37](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/common/Kconfig#L37>)                                             |
|    int | `CONFIG_SYSTEM_CLOCK_INIT_PRIORITY`            |                         0 | default  | [opt/zephyrproject/zephyr/drivers/timer/Kconfig:60](<../../../../../opt/zephyrproject/zephyr/drivers/timer/Kconfig#L60>)                                                         |
|   bool | `CONFIG_SYSTEM_TIMER_LPM_COMPANION_NONE`       |                         y | default  | _(implicit)_                                                                                                                                                                     |
|    int | `CONFIG_SYSTEM_WORKQUEUE_PRIORITY`             |                        -1 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:539](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L539>)                                                                     |
|    int | `CONFIG_SYSTEM_WORKQUEUE_STACK_SIZE`           |                      1024 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:533](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L533>)                                                                     |
|    int | `CONFIG_SYSTEM_WORKQUEUE_WORK_TIMEOUT_MS`      |                         0 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:557](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L557>)                                                                     |
|   bool | `CONFIG_SYS_CLOCK_EXISTS`                      |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:769](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L769>)                                                                     |
|    int | `CONFIG_SYS_CLOCK_HW_CYCLES_PER_SEC`           |                  84000000 | default  | [opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig:100](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig#L100>)                                     |
|    int | `CONFIG_SYS_CLOCK_MAX_TIMEOUT_DAYS`            |                       365 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:902](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L902>)                                                                     |
|    int | `CONFIG_SYS_CLOCK_TICKS_PER_SEC`               |                     10000 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:731](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L731>)                                                                     |
|    int | `CONFIG_SYS_HEAP_ALLOC_LOOPS`                  |                         3 | default  | [opt/zephyrproject/zephyr/lib/heap/Kconfig:36](<../../../../../opt/zephyrproject/zephyr/lib/heap/Kconfig#L36>)                                                                   |
|    int | `CONFIG_SYS_HEAP_ARRAY_SIZE`                   |                         0 | default  | [opt/zephyrproject/zephyr/lib/heap/Kconfig:57](<../../../../../opt/zephyrproject/zephyr/lib/heap/Kconfig#L57>)                                                                   |
|   bool | `CONFIG_SYS_HEAP_HARDENING_BASIC`              |                         y | default  | [opt/zephyrproject/zephyr/lib/heap/Kconfig:84](<../../../../../opt/zephyrproject/zephyr/lib/heap/Kconfig#L84>)                                                                   |
|   bool | `CONFIG_SYS_HEAP_LOG_LEVEL_DEFAULT`            |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|   bool | `CONFIG_SYS_HEAP_SMALL_ONLY`                   |                         y | default  | [opt/zephyrproject/zephyr/lib/heap/Kconfig:330](<../../../../../opt/zephyrproject/zephyr/lib/heap/Kconfig#L330>)                                                                 |
|   bool | `CONFIG_THREAD_ANALYZER_ISR_STACK_USAGE`       |                         y | default  | [opt/zephyrproject/zephyr/subsys/debug/thread\_analyzer/Kconfig:45](<../../../../../opt/zephyrproject/zephyr/subsys/debug/thread_analyzer/Kconfig#L45>)                          |
|   bool | `CONFIG_THREAD_ANALYZER_LOG_LEVEL_DEFAULT`     |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|   bool | `CONFIG_THREAD_ANALYZER_RUN_UNLOCKED`          |                         y | default  | [opt/zephyrproject/zephyr/subsys/debug/thread\_analyzer/Kconfig:56](<../../../../../opt/zephyrproject/zephyr/subsys/debug/thread_analyzer/Kconfig#L56>)                          |
|   bool | `CONFIG_THREAD_ANALYZER_USE_PRINTK`            |                         y | default  | [opt/zephyrproject/zephyr/subsys/debug/thread\_analyzer/Kconfig:28](<../../../../../opt/zephyrproject/zephyr/subsys/debug/thread_analyzer/Kconfig#L28>)                          |
|   bool | `CONFIG_THREAD_ANALYZER`                       |                         y | assigned | [videos/06-kconfig/code/switches/debug.conf:4](<../../../../videos/06-kconfig/code/switches/debug.conf#L4>)                                                                      |
|   bool | `CONFIG_THREAD_LOCAL_STORAGE`                  |                         y | selected | `PICOLIBC_USE_TOOLCHAIN && ARCH_HAS_THREAD_LOCAL_STORAGE && TOOLCHAIN_SUPPORTS_THREAD_LOCAL_STORAGE && y = y && <choice PICOLIBC_SOURCE>`                                        |
|   bool | `CONFIG_THREAD_MONITOR`                        |                         y | selected | `THREAD_ANALYZER && !ARCH_POSIX`                                                                                                                                                 |
|   bool | `CONFIG_THREAD_RUNTIME_STATS`                  |                         y | default  | [opt/zephyrproject/zephyr/subsys/debug/thread\_analyzer/Kconfig:24](<../../../../../opt/zephyrproject/zephyr/subsys/debug/thread_analyzer/Kconfig#L24>)                          |
|   bool | `CONFIG_THREAD_STACK_INFO`                     |                         y | selected | `ARM_MPU && CPU_HAS_MPU` \|\| <br> `THREAD_ANALYZER && !ARCH_POSIX`                                                                                                              |
|   bool | `CONFIG_TICKLESS_KERNEL`                       |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:1107](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L1107>)                                                                   |
|   bool | `CONFIG_TIMEOUT_64BIT`                         |                         y | selected | `MPSC_PBUF`                                                                                                                                                                      |
|   bool | `CONFIG_TIMEOUT_BACKEND_DLIST`                 |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:790](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L790>)                                                                     |
|    int | `CONFIG_TIMER_RANDOM_INITIAL_STATE`            |                 123456789 | default  | [opt/zephyrproject/zephyr/subsys/random/Kconfig:34](<../../../../../opt/zephyrproject/zephyr/subsys/random/Kconfig#L34>)                                                         |
|    int | `CONFIG_TIMESLICE_PRIORITY`                    |                         0 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:602](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L602>)                                                                     |
|    int | `CONFIG_TIMESLICE_SIZE`                        |                        20 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:591](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L591>)                                                                     |
|   bool | `CONFIG_TIMESLICING`                           |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:583](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L583>)                                                                     |
|   bool | `CONFIG_TIMEUTIL_APPLY_SKEW`                   |                         y | default  | [opt/zephyrproject/zephyr/lib/utils/Kconfig:132](<../../../../../opt/zephyrproject/zephyr/lib/utils/Kconfig#L132>)                                                               |
|   bool | `CONFIG_UART_CONSOLE_LOG_LEVEL_DEFAULT`        |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|   bool | `CONFIG_UART_CONSOLE`                          |                         y | assigned | [opt/zephyrproject/zephyr/boards/st/nucleo\_f401re/nucleo\_f401re\_defconfig:13](<../../../../../opt/zephyrproject/zephyr/boards/st/nucleo_f401re/nucleo_f401re_defconfig#L13>)  |
|   bool | `CONFIG_UART_LOG_LEVEL_DEFAULT`                |                         y | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:5](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L5>)                |
|   bool | `CONFIG_UART_STM32`                            |                         y | default  | [opt/zephyrproject/zephyr/drivers/serial/Kconfig.stm32:8](<../../../../../opt/zephyrproject/zephyr/drivers/serial/Kconfig.stm32#L8>)                                             |
|   bool | `CONFIG_UART_USE_RUNTIME_CONFIGURE`            |                         y | default  | [opt/zephyrproject/zephyr/drivers/serial/Kconfig:59](<../../../../../opt/zephyrproject/zephyr/drivers/serial/Kconfig#L59>)                                                       |
|   bool | `CONFIG_WAITQ_SIMPLE`                          |                         y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:325](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L325>)                                                                     |
|   bool | `CONFIG_WARN_DEPRECATED`                       |                         y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:1035](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L1035>)                                                                   |
|   bool | `CONFIG_XIP`                                   |                         y | implied  | `CPU_CORTEX_M && ARM`                                                                                                                                                            |

## Invisible symbols

|   Type | Name                                                        |                        Value |  Source  | Location                                                                                                                                                                                                                                                                      |
|-------:|:------------------------------------------------------------|-----------------------------:|:--------:|:------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|   bool | `CONFIG_ARCH_HAS_BIT_REV` (h)                               |                            y | selected | `ARMV7_M_ARMV8_M_MAINLINE && CPU_CORTEX_M && ARM`                                                                                                                                                                                                                             |
|   bool | `CONFIG_ARCH_HAS_CODE_DATA_RELOCATION` (h)                  |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_HAS_CPU_IDLE_HOOKS` (h)                        |                            y | selected | `ARM && CPU_CORTEX_M`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_HAS_CUSTOM_SWAP_TO_MAIN` (h)                   |                            y | selected | `CPU_CORTEX_M && !USE_SWITCH && ARM`                                                                                                                                                                                                                                          |
|   bool | `CONFIG_ARCH_HAS_DIRECT_INTERRUPTS` (h)                     |                            y | selected | `ARM`                                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_HAS_EXECUTABLE_PAGE_BIT` (h)                   |                            y | selected | `ARM_MPU && (CPU_AARCH32_CORTEX_R \|\| CPU_CORTEX_M) && CPU_HAS_MPU`                                                                                                                                                                                                          |
|   bool | `CONFIG_ARCH_HAS_EXTRA_EXCEPTION_INFO` (h)                  |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_HAS_IRQ_PENDING_OPS` (h)                       |                            y | selected | `CPU_CORTEX_M && !ARM_CUSTOM_INTERRUPT_CONTROLLER && !MULTI_LEVEL_INTERRUPTS && ARM`                                                                                                                                                                                          |
|   bool | `CONFIG_ARCH_HAS_ISR_TABLES_LOCAL_DECLARATION` (h)          |                            y | selected | `ARM`                                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_HAS_LLEXT_VENEERS` (h)                         |                            y | selected | `ARMV7_M_ARMV8_M_MAINLINE && CPU_CORTEX_M && ARM`                                                                                                                                                                                                                             |
|   bool | `CONFIG_ARCH_HAS_NESTED_EXCEPTION_DETECTION` (h)            |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_HAS_RAMFUNC_SUPPORT` (h)                       |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_HAS_SEMIHOST` (h)                              |                            y | selected | `ARM`                                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_HAS_SINGLE_THREAD_SUPPORT` (h)                 |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_HAS_STACK_PROTECTION` (h)                      |                            y | selected | `CPU_CORTEX_M && (ARM_MPU \|\| CPU_CORTEX_M_HAS_SPLIM) && ARM`                                                                                                                                                                                                                |
|   bool | `CONFIG_ARCH_HAS_SUSPEND_TO_RAM` (h)                        |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_HAS_THREAD_ABORT` (h)                          |                            y | selected | `CPU_CORTEX_M && !USE_SWITCH && ARM`                                                                                                                                                                                                                                          |
|   bool | `CONFIG_ARCH_HAS_THREAD_LOCAL_STORAGE` (h)                  |                            y | selected | `ARM && (CPU_AARCH32_CORTEX_R \|\| CPU_CORTEX_M \|\| CPU_AARCH32_CORTEX_A)`                                                                                                                                                                                                   |
|   bool | `CONFIG_ARCH_HAS_TIMING_FUNCTIONS` (h)                      |                            y | selected | `CPU_CORTEX_M && CPU_CORTEX_M_HAS_DWT && ARM`                                                                                                                                                                                                                                 |
|   bool | `CONFIG_ARCH_HAS_USERSPACE` (h)                             |                            y | selected | `CPU_CORTEX_M && ARM_MPU && ARM`                                                                                                                                                                                                                                              |
|   bool | `CONFIG_ARCH_HAS_VECTOR_TABLE_RELOCATION` (h)               |                            y | selected | `CPU_CORTEX_M && CPU_CORTEX_M_HAS_VTOR && ARM`                                                                                                                                                                                                                                |
|   bool | `CONFIG_ARCH_IS_SET` (h)                                    |                            y | selected | `ARM`                                                                                                                                                                                                                                                                         |
|    int | `CONFIG_ARCH_LOG_LEVEL` (h)                                 |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|   bool | `CONFIG_ARCH_MEM_DOMAIN_SUPPORTS_ISOLATED_STACKS` (h)       |                            y | selected | `ARM_MPU && (CPU_AARCH32_CORTEX_R \|\| CPU_CORTEX_M) && CPU_HAS_MPU`                                                                                                                                                                                                          |
|   bool | `CONFIG_ARCH_SUPPORTS_ARCH_HW_INIT` (h)                     |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_SUPPORTS_COREDUMP_STACK_PTR` (h)               |                            y | selected | `ARM && CPU_CORTEX_M`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_SUPPORTS_COREDUMP_THREADS` (h)                 |                            y | selected | `ARM && CPU_CORTEX_M`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_SUPPORTS_COREDUMP` (h)                         |                            y | selected | `ARM && CPU_CORTEX_M`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_SUPPORTS_ROM_OFFSET` (h)                       |                            y | selected | `ARM`                                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARCH_SUPPORTS_ROM_START` (h)                        |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
| string | `CONFIG_ARCH` (h)                                           |                        "arm" | default  | [opt/zephyrproject/zephyr/arch/arm/Kconfig:10](<../../../../../opt/zephyrproject/zephyr/arch/arm/Kconfig#L10>)                                                                                                                                                                |
|   bool | `CONFIG_ARMV7_M_ARMV8_M_FP` (h)                             |                            y | selected | `CPU_CORTEX_M4 && CPU_HAS_FPU && ARM`                                                                                                                                                                                                                                         |
|   bool | `CONFIG_ARMV7_M_ARMV8_M_MAINLINE` (h)                       |                            y | selected | `CPU_CORTEX_M4 && ARM`                                                                                                                                                                                                                                                        |
|    int | `CONFIG_ARM_MPU_REGION_MIN_ALIGN_AND_SIZE` (h)              |                           32 | default  | [opt/zephyrproject/zephyr/arch/arm/core/mpu/Kconfig:14](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/mpu/Kconfig#L14>)                                                                                                                                              |
|   bool | `CONFIG_ARM_STACK_PROTECTION` (h)                           |                            y | default  | [opt/zephyrproject/zephyr/arch/arm/core/Kconfig:244](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/Kconfig#L244>)                                                                                                                                                    |
|   bool | `CONFIG_ARM` (h)                                            |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_ASSEMBLER_ISA_THUMB2` (h)                           |                            y | default  | [opt/zephyrproject/zephyr/arch/arm/core/Kconfig:151](<../../../../../opt/zephyrproject/zephyr/arch/arm/core/Kconfig#L151>)                                                                                                                                                    |
|    int | `CONFIG_ASSERT_MODULE_DEFAULT_LEVEL` (h)                    |                            0 | default  | [opt/zephyrproject/zephyr/subsys/debug/zassert/Kconfig:137](<../../../../../opt/zephyrproject/zephyr/subsys/debug/zassert/Kconfig#L137>)                                                                                                                                      |
|   bool | `CONFIG_ATOMIC_OPERATIONS_BUILTIN` (h)                      |                            y | selected | `ARMV7_M_ARMV8_M_MAINLINE && CPU_CORTEX_M && ARM`                                                                                                                                                                                                                             |
|   bool | `CONFIG_BARRIER_OPERATIONS_ARCH` (h)                        |                            y | selected | `ARM`                                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_BOARD_NUCLEO_F401RE_STM32F401XE` (h)                |                            y | default  | [opt/zephyrproject/zephyr/boards/Kconfig.v2:14](<../../../../../opt/zephyrproject/zephyr/boards/Kconfig.v2#L14>)                                                                                                                                                              |
|   bool | `CONFIG_BOARD_NUCLEO_F401RE` (h)                            |                            y | default  | [opt/zephyrproject/zephyr/boards/Kconfig.v2:9](<../../../../../opt/zephyrproject/zephyr/boards/Kconfig.v2#L9>)                                                                                                                                                                |
| string | `CONFIG_BOARD_QUALIFIERS` (h)                               |                "stm32f401xe" | default  | [opt/zephyrproject/zephyr/boards/Kconfig.v2:20](<../../../../../opt/zephyrproject/zephyr/boards/Kconfig.v2#L20>)                                                                                                                                                              |
| string | `CONFIG_BOARD_REVISION` (h)                                 |                           "" | default  | [opt/zephyrproject/zephyr/boards/Kconfig:14](<../../../../../opt/zephyrproject/zephyr/boards/Kconfig#L14>)                                                                                                                                                                    |
| string | `CONFIG_BOARD_TARGET` (h)                                   | "nucleo\_f401re/stm32f401xe" | default  | [opt/zephyrproject/zephyr/boards/Kconfig:24](<../../../../../opt/zephyrproject/zephyr/boards/Kconfig#L24>)                                                                                                                                                                    |
| string | `CONFIG_BOARD` (h)                                          |             "nucleo\_f401re" | default  | [opt/zephyrproject/zephyr/boards/Kconfig:5](<../../../../../opt/zephyrproject/zephyr/boards/Kconfig#L5>)                                                                                                                                                                      |
| string | `CONFIG_BUILD_OUTPUT_UF2_FAMILY_ID` (h)                     |                 "0x57755a57" | default  | [opt/zephyrproject/zephyr/soc/st/stm32/stm32f4x/Kconfig.defconfig:45](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/stm32f4x/Kconfig.defconfig#L45>)                                                                                                                  |
|    int | `CONFIG_CBPRINTF_PACKAGE_LOG_LEVEL` (h)                     |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|    int | `CONFIG_CLOCK_CONTROL_LOG_LEVEL` (h)                        |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|    int | `CONFIG_CLOCK_STM32_HSE_CLOCK` (h)                          |                      8000000 | default  | [opt/zephyrproject/zephyr/drivers/clock\_control/Kconfig.stm32:27](<../../../../../opt/zephyrproject/zephyr/drivers/clock_control/Kconfig.stm32#L27>)                                                                                                                         |
|   bool | `CONFIG_COMMON_LIBC_ABORT` (h)                              |                            y | selected | `PICOLIBC && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>`                                                                                                                                                                                                              |
|   bool | `CONFIG_COMMON_LIBC_TIME` (h)                               |                            y | implied  | `PICOLIBC && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>`                                                                                                                                                                                                              |
|   bool | `CONFIG_CONSOLE_HAS_DRIVER` (h)                             |                            y | selected | `UART_CONSOLE && SERIAL && SERIAL_HAS_DRIVER && CONSOLE`                                                                                                                                                                                                                      |
|   bool | `CONFIG_COOP_ENABLED` (h)                                   |                            y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:78](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L78>)                                                                                                                                                                    |
|   bool | `CONFIG_CORTEX_M_SYSTICK_INSTALL_ISR` (h)                   |                            y | selected | `CORTEX_M_SYSTICK && CPU_CORTEX_M_HAS_SYSTICK && (DT_HAS_ARM_ARMV6M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV7M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV8M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV8_1M_SYSTICK_ENABLED) && SYS_CLOCK_EXISTS`                                              |
|   bool | `CONFIG_CPU_CORTEX_M4` (h)                                  |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_CPU_CORTEX_M_HAS_BASEPRI` (h)                       |                            y | selected | `ARMV7_M_ARMV8_M_MAINLINE && CPU_CORTEX_M && ARM`                                                                                                                                                                                                                             |
|   bool | `CONFIG_CPU_CORTEX_M_HAS_DWT` (h)                           |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_CPU_CORTEX_M_HAS_PROGRAMMABLE_FAULT_PRIOS` (h)      |                            y | selected | `ARMV7_M_ARMV8_M_MAINLINE && CPU_CORTEX_M && ARM`                                                                                                                                                                                                                             |
|   bool | `CONFIG_CPU_CORTEX_M_HAS_SYSTICK` (h)                       |                            y | selected | `ARMV7_M_ARMV8_M_MAINLINE && CPU_CORTEX_M && ARM`                                                                                                                                                                                                                             |
|   bool | `CONFIG_CPU_CORTEX_M_HAS_VTOR` (h)                          |                            y | selected | `ARMV7_M_ARMV8_M_MAINLINE && CPU_CORTEX_M && ARM`                                                                                                                                                                                                                             |
|   bool | `CONFIG_CPU_CORTEX_M` (h)                                   |                            y | selected | `CPU_CORTEX_M4 && ARM`                                                                                                                                                                                                                                                        |
|   bool | `CONFIG_CPU_CORTEX` (h)                                     |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_CPU_HAS_ARM_MPU` (h)                                |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_CPU_HAS_FPU` (h)                                    |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_CPU_HAS_MPU` (h)                                    |                            y | selected | `CPU_HAS_ARM_MPU && ARM`                                                                                                                                                                                                                                                      |
|   bool | `CONFIG_DT_HAS_ARDUINO_HEADER_R3_ENABLED` (h)               |                            y | default  | [Kconfig/Kconfig.dts:1308](<../Kconfig/Kconfig.dts#L1308>)                                                                                                                                                                                                                    |
|   bool | `CONFIG_DT_HAS_ARM_ARMV7M_SYSTICK_ENABLED` (h)              |                            y | default  | [Kconfig/Kconfig.dts:1353](<../Kconfig/Kconfig.dts#L1353>)                                                                                                                                                                                                                    |
|   bool | `CONFIG_DT_HAS_ARM_CORTEX_M4F_ENABLED` (h)                  |                            y | default  | [Kconfig/Kconfig.dts:1528](<../Kconfig/Kconfig.dts#L1528>)                                                                                                                                                                                                                    |
|   bool | `CONFIG_DT_HAS_ARM_V7M_NVIC_ENABLED` (h)                    |                            y | default  | [Kconfig/Kconfig.dts:1818](<../Kconfig/Kconfig.dts#L1818>)                                                                                                                                                                                                                    |
|   bool | `CONFIG_DT_HAS_FIXED_CLOCK_ENABLED` (h)                     |                            y | default  | [Kconfig/Kconfig.dts:3553](<../Kconfig/Kconfig.dts#L3553>)                                                                                                                                                                                                                    |
|   bool | `CONFIG_DT_HAS_FIXED_LAYOUT_ENABLED` (h)                    |                            y | default  | [Kconfig/Kconfig.dts:3563](<../Kconfig/Kconfig.dts#L3563>)                                                                                                                                                                                                                    |
|   bool | `CONFIG_DT_HAS_GPIO_KEYS_ENABLED` (h)                       |                            y | default  | [Kconfig/Kconfig.dts:3858](<../Kconfig/Kconfig.dts#L3858>)                                                                                                                                                                                                                    |
|   bool | `CONFIG_DT_HAS_GPIO_LEDS_ENABLED` (h)                       |                            y | default  | [Kconfig/Kconfig.dts:3863](<../Kconfig/Kconfig.dts#L3863>)                                                                                                                                                                                                                    |
|   bool | `CONFIG_DT_HAS_MMIO_SRAM_ENABLED` (h)                       |                            y | default  | [Kconfig/Kconfig.dts:7198](<../Kconfig/Kconfig.dts#L7198>)                                                                                                                                                                                                                    |
|   bool | `CONFIG_DT_HAS_PWM_LEDS_ENABLED` (h)                        |                            y | default  | [Kconfig/Kconfig.dts:11253](<../Kconfig/Kconfig.dts#L11253>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_SOC_NV_FLASH_ENABLED` (h)                    |                            y | default  | [Kconfig/Kconfig.dts:14718](<../Kconfig/Kconfig.dts#L14718>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_MORPHO_HEADER_ENABLED` (h)                |                            y | default  | [Kconfig/Kconfig.dts:16328](<../Kconfig/Kconfig.dts#L16328>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32F4_ADC_ENABLED` (h)                  |                            y | default  | [Kconfig/Kconfig.dts:15803](<../Kconfig/Kconfig.dts#L15803>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32F4_FLASH_CONTROLLER_ENABLED` (h)     |                            y | default  | [Kconfig/Kconfig.dts:15808](<../Kconfig/Kconfig.dts#L15808>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32F4_NV_FLASH_ENABLED` (h)             |                            y | default  | [Kconfig/Kconfig.dts:15818](<../Kconfig/Kconfig.dts#L15818>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32F4_RCC_ENABLED` (h)                  |                            y | default  | [Kconfig/Kconfig.dts:15823](<../Kconfig/Kconfig.dts#L15823>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32FX_PLL_CLOCK_ENABLED` (h)            |                            y | default  | [Kconfig/Kconfig.dts:15843](<../Kconfig/Kconfig.dts#L15843>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_ADC_ENABLED` (h)                    |                            y | default  | [Kconfig/Kconfig.dts:15183](<../Kconfig/Kconfig.dts#L15183>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_EXTI_ENABLED` (h)                   |                            y | default  | [Kconfig/Kconfig.dts:15328](<../Kconfig/Kconfig.dts#L15328>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_FLASH_CONTROLLER_ENABLED` (h)       |                            y | default  | [Kconfig/Kconfig.dts:15338](<../Kconfig/Kconfig.dts#L15338>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_GPIO_ENABLED` (h)                   |                            y | default  | [Kconfig/Kconfig.dts:15363](<../Kconfig/Kconfig.dts#L15363>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_HSE_CLOCK_ENABLED` (h)              |                            y | default  | [Kconfig/Kconfig.dts:15373](<../Kconfig/Kconfig.dts#L15373>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_I2C_V1_ENABLED` (h)                 |                            y | default  | [Kconfig/Kconfig.dts:15388](<../Kconfig/Kconfig.dts#L15388>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_NVM_OTP_ENABLED` (h)                |                            y | default  | [Kconfig/Kconfig.dts:15473](<../Kconfig/Kconfig.dts#L15473>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_NV_FLASH_ENABLED` (h)               |                            y | default  | [Kconfig/Kconfig.dts:15468](<../Kconfig/Kconfig.dts#L15468>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_PINCTRL_ENABLED` (h)                |                            y | default  | [Kconfig/Kconfig.dts:15513](<../Kconfig/Kconfig.dts#L15513>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_PWM_ENABLED` (h)                    |                            y | default  | [Kconfig/Kconfig.dts:15518](<../Kconfig/Kconfig.dts#L15518>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_PWR_ENABLED` (h)                    |                            y | default  | [Kconfig/Kconfig.dts:15523](<../Kconfig/Kconfig.dts#L15523>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_RCC_RCTL_ENABLED` (h)               |                            y | default  | [Kconfig/Kconfig.dts:15558](<../Kconfig/Kconfig.dts#L15558>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_RTC_ENABLED` (h)                    |                            y | default  | [Kconfig/Kconfig.dts:15573](<../Kconfig/Kconfig.dts#L15573>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_SPI_ENABLED` (h)                    |                            y | default  | [Kconfig/Kconfig.dts:15593](<../Kconfig/Kconfig.dts#L15593>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_TEMP_CAL_ENABLED` (h)               |                            y | default  | [Kconfig/Kconfig.dts:15618](<../Kconfig/Kconfig.dts#L15618>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_TIMERS_ENABLED` (h)                 |                            y | default  | [Kconfig/Kconfig.dts:15623](<../Kconfig/Kconfig.dts#L15623>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_UART_ENABLED` (h)                   |                            y | default  | [Kconfig/Kconfig.dts:15633](<../Kconfig/Kconfig.dts#L15633>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_USART_ENABLED` (h)                  |                            y | default  | [Kconfig/Kconfig.dts:15643](<../Kconfig/Kconfig.dts#L15643>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_VBAT_ENABLED` (h)                   |                            y | default  | [Kconfig/Kconfig.dts:15658](<../Kconfig/Kconfig.dts#L15658>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_VREF_ENABLED` (h)                   |                            y | default  | [Kconfig/Kconfig.dts:15673](<../Kconfig/Kconfig.dts#L15673>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ST_STM32_WINDOW_WATCHDOG_ENABLED` (h)        |                            y | default  | [Kconfig/Kconfig.dts:15688](<../Kconfig/Kconfig.dts#L15688>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_USB_NOP_XCEIV_ENABLED` (h)                   |                            y | default  | [Kconfig/Kconfig.dts:17848](<../Kconfig/Kconfig.dts#L17848>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ZEPHYR_MAPPED_PARTITION_ENABLED` (h)         |                            y | default  | [Kconfig/Kconfig.dts:19398](<../Kconfig/Kconfig.dts#L19398>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ZEPHYR_MEMORY_REGION_ENABLED` (h)            |                            y | default  | [Kconfig/Kconfig.dts:19443](<../Kconfig/Kconfig.dts#L19443>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_DT_HAS_ZEPHYR_POWER_STATE_ENABLED` (h)              |                            y | default  | [Kconfig/Kconfig.dts:19593](<../Kconfig/Kconfig.dts#L19593>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_FULL_LIBC_SUPPORTED` (h)                            |                            y | selected | `PICOLIBC_SUPPORTED && (y = y \|\| (ZEPHYR_PICOLIBC_MODULE && !REQUIRES_FULL_LIBCPP))`                                                                                                                                                                                        |
|    int | `CONFIG_GEN_IRQ_START_VECTOR` (h)                           |                            0 | default  | [opt/zephyrproject/zephyr/arch/Kconfig:748](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L748>)                                                                                                                                                                      |
|   bool | `CONFIG_GEN_PRIV_STACKS` (h)                                |                            y | selected | `ARM`                                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_HAS_CMSIS_CORE_M` (h)                               |                            y | selected | `HAS_CMSIS_CORE && CPU_CORTEX_M`                                                                                                                                                                                                                                              |
|   bool | `CONFIG_HAS_CMSIS_CORE` (h)                                 |                            y | selected | `HAS_STM32CUBE && SOC_FAMILY_STM32` \|\| <br> `CPU_CORTEX_M && ARM`                                                                                                                                                                                                           |
|   bool | `CONFIG_HAS_FLASH_LOAD_OFFSET` (h)                          |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_HAS_PM` (h)                                         |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_HAS_POWEROFF` (h)                                   |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_HAS_SEGGER_RTT` (h)                                 |                            y | selected | `SOC_FAMILY_STM32 && ZEPHYR_SEGGER_MODULE`                                                                                                                                                                                                                                    |
|   bool | `CONFIG_HAS_STM32CUBE` (h)                                  |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_HAS_STM32_FLASH_PREFETCH` (h)                       |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_HAS_SWO` (h)                                        |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_INSTRUMENT_THREAD_SWITCHING` (h)                    |                            y | selected | `SCHED_THREAD_USAGE && !USE_SWITCH && THREAD_RUNTIME_STATS`                                                                                                                                                                                                                   |
|    int | `CONFIG_INTC_LOG_LEVEL` (h)                                 |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|   bool | `CONFIG_ISA_THUMB2` (h)                                     |                            y | selected | `ARMV7_M_ARMV8_M_MAINLINE && CPU_CORTEX_M && ARM`                                                                                                                                                                                                                             |
|   bool | `CONFIG_ISR_TABLES_LOCAL_DECLARATION_SUPPORTED` (h)         |                            y | default  | [opt/zephyrproject/zephyr/arch/Kconfig:593](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L593>)                                                                                                                                                                      |
|    int | `CONFIG_KERNEL_LOG_LEVEL` (h)                               |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|   bool | `CONFIG_LD_LINKER_SCRIPT_SUPPORTED` (h)                     |                            y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:196](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L196>)                                                                                                                                                                  |
|   bool | `CONFIG_LIBC_ERRNO` (h)                                     |                            y | selected | `PICOLIBC && THREAD_LOCAL_STORAGE && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>`                                                                                                                                                                                      |
|   bool | `CONFIG_LINKER_DEVNULL_SUPPORT` (h)                         |                            y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:350](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L350>)                                                                                                                                                                  |
|    int | `CONFIG_LINKER_ITERABLE_SUBALIGN` (h)                       |                            4 | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:344](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L344>)                                                                                                                                                                  |
|   bool | `CONFIG_LITTLE_ENDIAN` (h)                                  |                            y | default  | [opt/zephyrproject/zephyr/arch/Kconfig:283](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L283>)                                                                                                                                                                      |
|   bool | `CONFIG_LOG_BACKEND_SUPPORTS_FORMAT_TIMESTAMP` (h)          |                            y | selected | `LOG_BACKEND_UART && UART_CONSOLE && !LOG_FRONTEND_ONLY && !LOG_MODE_MINIMAL && LOG`                                                                                                                                                                                          |
|    int | `CONFIG_LOG_BACKEND_UART_OUTPUT_DEFAULT` (h)                |                            0 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_format\_config:42](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_format_config#L42>)                                                                                            |
|   bool | `CONFIG_MINIMAL_LIBC_SUPPORTED` (h)                         |                            y | default  | [opt/zephyrproject/zephyr/lib/libc/Kconfig:42](<../../../../../opt/zephyrproject/zephyr/lib/libc/Kconfig#L42>)                                                                                                                                                                |
|    int | `CONFIG_MPU_LOG_LEVEL` (h)                                  |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|   bool | `CONFIG_MPU_REQUIRES_POWER_OF_TWO_ALIGNMENT` (h)            |                            y | selected | `ARM_MPU && !(CPU_HAS_NXP_SYSMPU \|\| ARMV8_M_BASELINE \|\| ARMV8_M_MAINLINE \|\| AARCH32_ARMV8_R) && CPU_HAS_MPU`                                                                                                                                                            |
|   bool | `CONFIG_NEED_LIBC_MEM_PARTITION` (h)                        |                            y | selected | `PICOLIBC && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>` \|\| <br> `COMMON_LIBC_MALLOC && COMMON_LIBC_MALLOC_ARENA_SIZE != 0`                                                                                                                                         |
|    int | `CONFIG_NUM_IRQS` (h)                                       |                           74 | default  | [opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig:30](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.defconfig#L30>)                                                                                                                                    |
|   bool | `CONFIG_PICOLIBC_DEFAULT` (h)                               |                            y | default  | [opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig:21](<../../../../../opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig#L21>)                                                                                                                                                                |
|   bool | `CONFIG_PICOLIBC_SUPPORTED` (h)                             |                            y | default  | [opt/zephyrproject/zephyr/lib/libc/Kconfig:58](<../../../../../opt/zephyrproject/zephyr/lib/libc/Kconfig#L58>)                                                                                                                                                                |
|    int | `CONFIG_PINCTRL_LOG_LEVEL` (h)                              |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|   bool | `CONFIG_PM_STATE_SET_IRQ_UNLOCKED` (h)                      |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_PREEMPT_ENABLED` (h)                                |                            y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:81](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L81>)                                                                                                                                                                    |
|    int | `CONFIG_SEM_LOCK_STRIPES` (h)                               |                            1 | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:355](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L355>)                                                                                                                                                                  |
|   bool | `CONFIG_SERIAL_HAS_DRIVER` (h)                              |                            y | selected | `UART_STM32 && DT_HAS_ST_STM32_UART_ENABLED && SERIAL`                                                                                                                                                                                                                        |
|   bool | `CONFIG_SERIAL_SUPPORT_INTERRUPT` (h)                       |                            y | selected | `UART_STM32 && DT_HAS_ST_STM32_UART_ENABLED && SERIAL`                                                                                                                                                                                                                        |
|   bool | `CONFIG_SOC_EARLY_INIT_HOOK` (h)                            |                            y | selected | `SOC_SERIES_STM32F4X && SOC_FAMILY_STM32`                                                                                                                                                                                                                                     |
|   bool | `CONFIG_SOC_FAMILY_STM32` (h)                               |                            y | selected | `SOC_SERIES_STM32F4X`                                                                                                                                                                                                                                                         |
| string | `CONFIG_SOC_FAMILY` (h)                                     |                      "stm32" | default  | [opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.soc:10](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/Kconfig.soc#L10>)                                                                                                                                                |
|    int | `CONFIG_SOC_LOG_LEVEL` (h)                                  |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|   bool | `CONFIG_SOC_SERIES_STM32F4X` (h)                            |                            y | selected | `SOC_STM32F401XE`                                                                                                                                                                                                                                                             |
| string | `CONFIG_SOC_SERIES` (h)                                     |                   "stm32f4x" | default  | [opt/zephyrproject/zephyr/soc/st/stm32/stm32f4x/Kconfig.soc:11](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/stm32f4x/Kconfig.soc#L11>)                                                                                                                              |
|   bool | `CONFIG_SOC_STM32F401XE` (h)                                |                            y | selected | `BOARD_NUCLEO_F401RE`                                                                                                                                                                                                                                                         |
| string | `CONFIG_SOC` (h)                                            |                "stm32f401xe" | default  | [opt/zephyrproject/zephyr/soc/st/stm32/stm32f4x/Kconfig.soc:113](<../../../../../opt/zephyrproject/zephyr/soc/st/stm32/stm32f4x/Kconfig.soc#L113>)                                                                                                                            |
|    hex | `CONFIG_SRAM_OFFSET` (h)                                    |                            0 | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:263](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L263>)                                                                                                                                                                  |
|   bool | `CONFIG_STM32_GPIOPORT_MGR` (h)                             |                            y | selected | `PINCTRL_STM32 && (DT_HAS_ST_STM32_PINCTRL_ENABLED \|\| DT_HAS_ST_STM32F1_PINCTRL_ENABLED) && (DT_HAS_ST_STM32_GPIO_ENABLED \|\| DT_HAS_ST_STM32MP2_GPIO_ENABLED) && PINCTRL`                                                                                                 |
|   bool | `CONFIG_SWAP_NONATOMIC` (h)                                 |                            y | selected | `CPU_CORTEX_M && ARM`                                                                                                                                                                                                                                                         |
|   bool | `CONFIG_SYSTEM_TIMER_HAS_DISABLE_SUPPORT` (h)               |                            y | selected | `CORTEX_M_SYSTICK && CPU_CORTEX_M_HAS_SYSTICK && (DT_HAS_ARM_ARMV6M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV7M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV8M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV8_1M_SYSTICK_ENABLED) && SYS_CLOCK_EXISTS`                                              |
|   bool | `CONFIG_SYSTEM_TIMER_HAS_LPM_COMPANION_SUPPORT` (h)         |                            y | selected | `CORTEX_M_SYSTICK && CPU_CORTEX_M_HAS_SYSTICK && (DT_HAS_ARM_ARMV6M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV7M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV8M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV8_1M_SYSTICK_ENABLED) && SYS_CLOCK_EXISTS`                                              |
|    int | `CONFIG_SYS_HEAP_HARDENING_LEVEL` (h)                       |                            1 | default  | [opt/zephyrproject/zephyr/lib/heap/Kconfig:149](<../../../../../opt/zephyrproject/zephyr/lib/heap/Kconfig#L149>)                                                                                                                                                              |
|    int | `CONFIG_SYS_HEAP_LOG_LEVEL` (h)                             |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|   bool | `CONFIG_TAINT_BLOBS` (h)                                    |                            y | selected | `ZEPHYR_HAL_ESPRESSIF_MODULE`                                                                                                                                                                                                                                                 |
|   bool | `CONFIG_TAINT` (h)                                          |                            y | selected | `TAINT_BLOBS`                                                                                                                                                                                                                                                                 |
|   bool | `CONFIG_TC_PROVIDES_POSIX_C_LANG_SUPPORT_R` (h)             |                            y | selected | `PICOLIBC && PICOLIBC_SUPPORTED && <choice LIBC_IMPLEMENTATION>`                                                                                                                                                                                                              |
|    int | `CONFIG_THREAD_ANALYZER_LOG_LEVEL` (h)                      |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|   bool | `CONFIG_TICKLESS_CAPABLE` (h)                               |                            y | selected | `CORTEX_M_SYSTICK && CPU_CORTEX_M_HAS_SYSTICK && (DT_HAS_ARM_ARMV6M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV7M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV8M_SYSTICK_ENABLED \|\| DT_HAS_ARM_ARMV8_1M_SYSTICK_ENABLED) && SYS_CLOCK_EXISTS`                                              |
|   bool | `CONFIG_TIMER_HAS_64BIT_CYCLE_COUNTER` (h)                  |                            y | selected | `CORTEX_M_SYSTICK_64BIT_CYCLE_COUNTER && CORTEX_M_SYSTICK && SYS_CLOCK_EXISTS`                                                                                                                                                                                                |
|   bool | `CONFIG_TOOLCHAIN_HAS_BUILTIN_FFS` (h)                      |                            y | default  | [opt/zephyrproject/zephyr/arch/Kconfig:1515](<../../../../../opt/zephyrproject/zephyr/arch/Kconfig#L1515>)                                                                                                                                                                    |
|   bool | `CONFIG_TOOLCHAIN_SUPPORTS_GNU_EXTENSIONS` (h)              |                            y | selected | `TOOLCHAIN_ZEPHYR_SUPPORTS_GNU_EXTENSIONS`                                                                                                                                                                                                                                    |
|   bool | `CONFIG_TOOLCHAIN_SUPPORTS_STATIC_INIT_GNU` (h)             |                            y | default  | [opt/zephyrproject/zephyr/kernel/Kconfig:1137](<../../../../../opt/zephyrproject/zephyr/kernel/Kconfig#L1137>)                                                                                                                                                                |
|   bool | `CONFIG_TOOLCHAIN_SUPPORTS_THREAD_LOCAL_STORAGE` (h)        |                            y | selected | `TOOLCHAIN_ZEPHYR_SUPPORTS_THREAD_LOCAL_STORAGE`                                                                                                                                                                                                                              |
|   bool | `CONFIG_TOOLCHAIN_SUPPORTS_VARIABLE_CLEANUP_ATTRIBUTE` (h)  |                            y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:620](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L620>)                                                                                                                                                                  |
|   bool | `CONFIG_TOOLCHAIN_SUPPORTS_VLA_IN_STATEMENTS` (h)           |                            y | default  | [opt/zephyrproject/zephyr/Kconfig.zephyr:613](<../../../../../opt/zephyrproject/zephyr/Kconfig.zephyr#L613>)                                                                                                                                                                  |
|   bool | `CONFIG_TOOLCHAIN_ZEPHYR_1_0` (h)                           |                            y | default  | [opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig:4](<../../../../../opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig#L4>)                                                                                                                                                                  |
|   bool | `CONFIG_TOOLCHAIN_ZEPHYR_SUPPORTS_GNU_EXTENSIONS` (h)       |                            y | default  | [opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig:11](<../../../../../opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig#L11>)                                                                                                                                                                |
|   bool | `CONFIG_TOOLCHAIN_ZEPHYR_SUPPORTS_THREAD_LOCAL_STORAGE` (h) |                            y | default  | [opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig:7](<../../../../../opt/zephyr-sdk-1.0.1/cmake/zephyr/Kconfig#L7>)                                                                                                                                                                  |
|    int | `CONFIG_UART_CONSOLE_LOG_LEVEL` (h)                         |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|    int | `CONFIG_UART_LOG_LEVEL` (h)                                 |                            4 | default  | [opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log\_config:36](<../../../../../opt/zephyrproject/zephyr/subsys/logging/Kconfig.template.log_config#L36>)                                                                                                           |
|   bool | `CONFIG_USE_STM32_LL_RCC` (h)                               |                            y | selected | `CLOCK_CONTROL_STM32_CUBE && (SOC_SERIES_STM32MP1X \|\| SOC_SERIES_STM32MP13X \|\| SOC_SERIES_STM32MP2X \|\| SOC_SERIES_STM32H7X \|\| SOC_SERIES_STM32H7RSX \|\| SOC_SERIES_STM32F4X \|\| SOC_SERIES_STM32F7X \|\| SOC_SERIES_STM32N6X) && SOC_FAMILY_STM32 && CLOCK_CONTROL` |
|   bool | `CONFIG_USE_STM32_LL_UTILS` (h)                             |                            y | selected | `CLOCK_CONTROL_STM32_CUBE && SOC_FAMILY_STM32 && CLOCK_CONTROL`                                                                                                                                                                                                               |
|   bool | `CONFIG_USE_SWITCH_SUPPORTED` (h)                           |                            y | selected | `ARMV7_M_ARMV8_M_MAINLINE && !TRUSTED_EXECUTION_NONSECURE && CPU_CORTEX_M && ARM`                                                                                                                                                                                             |
|   bool | `CONFIG_ZEPHYR_CMSIS_6_MODULE` (h)                          |                            y | default  | [Kconfig/Kconfig.modules:11](<../Kconfig/Kconfig.modules#L11>)                                                                                                                                                                                                                |
|   bool | `CONFIG_ZEPHYR_CMSIS_MODULE` (h)                            |                            y | default  | [Kconfig/Kconfig.modules:5](<../Kconfig/Kconfig.modules#L5>)                                                                                                                                                                                                                  |
|   bool | `CONFIG_ZEPHYR_HAL_ESPRESSIF_MODULE_BLOBS` (h)              |                            y | default  | [Kconfig/Kconfig.modules:22](<../Kconfig/Kconfig.modules#L22>)                                                                                                                                                                                                                |
|   bool | `CONFIG_ZEPHYR_HAL_ESPRESSIF_MODULE` (h)                    |                            y | default  | [Kconfig/Kconfig.modules:17](<../Kconfig/Kconfig.modules#L17>)                                                                                                                                                                                                                |
|   bool | `CONFIG_ZEPHYR_HAL_STM32_MODULE` (h)                        |                            y | default  | [Kconfig/Kconfig.modules:26](<../Kconfig/Kconfig.modules#L26>)                                                                                                                                                                                                                |
|   bool | `CONFIG_ZEPHYR_MCUBOOT_MODULE` (h)                          |                            y | default  | [Kconfig/Kconfig.modules:32](<../Kconfig/Kconfig.modules#L32>)                                                                                                                                                                                                                |
|   bool | `CONFIG_ZEPHYR_PICOLIBC_MODULE` (h)                         |                            y | default  | [Kconfig/Kconfig.modules:37](<../Kconfig/Kconfig.modules#L37>)                                                                                                                                                                                                                |
|   bool | `CONFIG_ZEPHYR_SEGGER_MODULE` (h)                           |                            y | default  | [Kconfig/Kconfig.modules:43](<../Kconfig/Kconfig.modules#L43>)                                                                                                                                                                                                                |

## Unset symbols

    # CONFIG_ACPI is not set
    # CONFIG_ADC is not set
    # CONFIG_APPLICATION_DEFINED_SYSCALL is not set
    # CONFIG_ARCH_HAS_WORD_GRANULAR_ACCESS_INSTR_MEM is not set
    # CONFIG_ARCH_LOG_LEVEL_DBG is not set
    # CONFIG_ARCH_LOG_LEVEL_ERR is not set
    # CONFIG_ARCH_LOG_LEVEL_INF is not set
    # CONFIG_ARCH_LOG_LEVEL_OFF is not set
    # CONFIG_ARCH_LOG_LEVEL_WRN is not set
    # CONFIG_ARM_MPU_SKIP_ARCH_INIT is not set
    # CONFIG_ARM_MPU_SRAM_WRITE_THROUGH is not set
    # CONFIG_ARM_SCMI is not set
    # CONFIG_ARM_ZIMAGE_HEADER is not set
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
    # CONFIG_BINDESC is not set
    # CONFIG_BIOMETRICS is not set
    # CONFIG_BOOTARGS is not set
    # CONFIG_BOOTLOADER_BOSSA is not set
    # CONFIG_BOOTLOADER_MCUBOOT is not set
    # CONFIG_BOOT_CLEAR_SCREEN is not set
    # CONFIG_BOOT_FDT is not set
    # CONFIG_BT is not set
    # CONFIG_BUILD_ALIGN_LMA is not set
    # CONFIG_BUILD_ONLY_NO_BLOBS is not set
    # CONFIG_BUILD_OUTPUT_COMPRESS_DEBUG_SECTIONS is not set
    # CONFIG_BUILD_OUTPUT_EXE is not set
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
    # CONFIG_CBPRINTF_PACKAGE_LOG_LEVEL_DBG is not set
    # CONFIG_CBPRINTF_PACKAGE_LOG_LEVEL_ERR is not set
    # CONFIG_CBPRINTF_PACKAGE_LOG_LEVEL_INF is not set
    # CONFIG_CBPRINTF_PACKAGE_LOG_LEVEL_OFF is not set
    # CONFIG_CBPRINTF_PACKAGE_LOG_LEVEL_WRN is not set
    # CONFIG_CBPRINTF_PACKAGE_LONGDOUBLE is not set
    # CONFIG_CBPRINTF_REDUCED_INTEGRAL is not set
    # CONFIG_CHARACTER_FRAMEBUFFER is not set
    # CONFIG_CHARGER is not set
    # CONFIG_CLEANUP_INTERMEDIATE_FILES is not set
    # CONFIG_CLOCK_CONTROL_FIXED_RATE_CLOCK is not set
    # CONFIG_CLOCK_CONTROL_LOG_LEVEL_DBG is not set
    # CONFIG_CLOCK_CONTROL_LOG_LEVEL_ERR is not set
    # CONFIG_CLOCK_CONTROL_LOG_LEVEL_INF is not set
    # CONFIG_CLOCK_CONTROL_LOG_LEVEL_OFF is not set
    # CONFIG_CLOCK_CONTROL_LOG_LEVEL_WRN is not set
    # CONFIG_CLOCK_MONITOR is not set
    # CONFIG_CMAKE_LINKER_GENERATOR is not set
    # CONFIG_CMSIS_M_CHECK_DEVICE_DEFINES is not set
    # CONFIG_COBS is not set
    # CONFIG_CODE_DATA_RELOCATION is not set
    # CONFIG_CODE_DATA_RELOCATION_SRAM is not set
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
    # CONFIG_CORTEX_M_DEBUG_MONITOR_HOOK is not set
    # CONFIG_CORTEX_M_DWT is not set
    # CONFIG_CORTEX_M_ERRATUM_440977_WORKAROUND is not set
    # CONFIG_CORTEX_M_SYSTICK_LPM_TIMER_COUNTER is not set
    # CONFIG_CORTEX_M_SYSTICK_LPM_TIMER_HOOKS is not set
    # CONFIG_CORTEX_M_SYSTICK_LPM_TIMER_NONE is not set
    # CONFIG_CORTEX_M_SYSTICK_RESET_BY_LPM is not set
    # CONFIG_COUNTER is not set
    # CONFIG_CPP is not set
    # CONFIG_CPU_FREQ is not set
    # CONFIG_CPU_HAS_CUSTOM_FIXED_SOC_MPU_REGIONS is not set
    # CONFIG_CPU_LOAD is not set
    # CONFIG_CPU_LOAD_METRIC is not set
    # CONFIG_CRC is not set
    # CONFIG_CRC_DRIVER is not set
    # CONFIG_CRYPTO is not set
    # CONFIG_CSPRNG_NEEDED is not set
    # CONFIG_CS_TRACE_DEFMT is not set
    # CONFIG_CUSTOM_SECTION_ALIGN is not set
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
    # CONFIG_DYNAMIC_INTERRUPTS is not set
    # CONFIG_DYNAMIC_THREAD is not set
    # CONFIG_EC_HOST_CMD is not set
    # CONFIG_EDAC is not set
    # CONFIG_EEPROM is not set
    # CONFIG_EFI_CONSOLE is not set
    # CONFIG_EMIT_ALL_SYSCALLS is not set
    # CONFIG_EMUL is not set
    # CONFIG_ENTROPY_GENERATOR is not set
    # CONFIG_ESPI is not set
    # CONFIG_EVENTFD is not set
    # CONFIG_EVENTS is not set
    # CONFIG_EXCEPTION_DUMP_HOOK is not set
    # CONFIG_EXTERNAL_LIBC is not set
    # CONFIG_EXTRA_EXCEPTION_INFO is not set
    # CONFIG_FIDO2 is not set
    # CONFIG_FILE_SYSTEM is not set
    # CONFIG_FILE_SYSTEM_LIB_LINK is not set
    # CONFIG_FLASH is not set
    # CONFIG_FORCE_COVERAGE is not set
    # CONFIG_FORCE_NO_ASSERT is not set
    # CONFIG_FORTIFY_SOURCE_NONE is not set
    # CONFIG_FORTIFY_SOURCE_RUN_TIME is not set
    # CONFIG_FP16_ALT is not set
    # CONFIG_FPGA is not set
    # CONFIG_FPU is not set
    # CONFIG_FRAME_POINTER is not set
    # CONFIG_FUEL_GAUGE is not set
    # CONFIG_GEN_SW_ISR_TABLE_SWITCH is not set
    # CONFIG_GETOPT_LONG is not set
    # CONFIG_GNSS is not set
    # CONFIG_GNSS_RTK is not set
    # CONFIG_GNU_C_EXTENSIONS is not set
    # CONFIG_GPIO is not set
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
    # CONFIG_INIT_ARCH_HW_AT_BOOT is not set
    # CONFIG_INPUT is not set
    # CONFIG_INSTRUMENTATION is not set
    # CONFIG_INTC_LOG_LEVEL_DBG is not set
    # CONFIG_INTC_LOG_LEVEL_ERR is not set
    # CONFIG_INTC_LOG_LEVEL_INF is not set
    # CONFIG_INTC_LOG_LEVEL_OFF is not set
    # CONFIG_INTC_LOG_LEVEL_WRN is not set
    # CONFIG_IPC_SERVICE is not set
    # CONFIG_IPM is not set
    # CONFIG_IPM_CONSOLE_RECEIVER is not set
    # CONFIG_IPM_CONSOLE_SENDER is not set
    # CONFIG_IRQ_VECTOR_TABLE_JUMP_BY_CODE is not set
    # CONFIG_ISR_TABLES_LOCAL_DECLARATION is not set
    # CONFIG_IS_BOOTLOADER is not set
    # CONFIG_JSON_LIBRARY is not set
    # CONFIG_JWT is not set
    # CONFIG_KERNEL_LOG_LEVEL_DBG is not set
    # CONFIG_KERNEL_LOG_LEVEL_ERR is not set
    # CONFIG_KERNEL_LOG_LEVEL_INF is not set
    # CONFIG_KERNEL_LOG_LEVEL_OFF is not set
    # CONFIG_KERNEL_LOG_LEVEL_WRN is not set
    # CONFIG_LED is not set
    # CONFIG_LED_STRIP is not set
    # CONFIG_LEGACY_GENERATED_INCLUDE_PATH is not set
    # CONFIG_LIBC_ALLOW_LESS_THAN_64BIT_TIME is not set
    # CONFIG_LIN is not set
    # CONFIG_LINKER_DEVNULL_MEMORY is not set
    # CONFIG_LINKER_ORPHAN_SECTION_ERROR is not set
    # CONFIG_LINKER_ORPHAN_SECTION_PLACE is not set
    # CONFIG_LINKER_USE_BOOT_SECTION is not set
    # CONFIG_LLEXT is not set
    # CONFIG_LLEXT_EDK is not set
    # CONFIG_LOG_ALWAYS_RUNTIME is not set
    # CONFIG_LOG_BACKEND_CRLF_LFONLY is not set
    # CONFIG_LOG_BACKEND_CRLF_NONE is not set
    # CONFIG_LOG_BACKEND_IPC_SERVICE is not set
    # CONFIG_LOG_BACKEND_SKIP_SOURCE is not set
    # CONFIG_LOG_BACKEND_SWO is not set
    # CONFIG_LOG_BACKEND_UART_OUTPUT_CUSTOM is not set
    # CONFIG_LOG_BACKEND_UART_OUTPUT_DICTIONARY is not set
    # CONFIG_LOG_BLOCK_IN_THREAD is not set
    # CONFIG_LOG_CUSTOM_FORMAT_SUPPORT is not set
    # CONFIG_LOG_CUSTOM_HEADER is not set
    # CONFIG_LOG_DBG_COLOR_BLUE is not set
    # CONFIG_LOG_DOMAIN_NAME_PREFIX is not set
    # CONFIG_LOG_FMT_SECTION is not set
    # CONFIG_LOG_FMT_STRING_VALIDATE is not set
    # CONFIG_LOG_FRONTEND is not set
    # CONFIG_LOG_FRONTEND_OPT_API is not set
    # CONFIG_LOG_FUNC_NAME_PREFIX_ERR is not set
    # CONFIG_LOG_FUNC_NAME_PREFIX_INF is not set
    # CONFIG_LOG_FUNC_NAME_PREFIX_WRN is not set
    # CONFIG_LOG_INFO_COLOR_GREEN is not set
    # CONFIG_LOG_MEM_UTILIZATION is not set
    # CONFIG_LOG_MIPI_SYST_ENABLE is not set
    # CONFIG_LOG_MODE_IMMEDIATE is not set
    # CONFIG_LOG_MODE_MINIMAL is not set
    # CONFIG_LOG_MULTIDOMAIN is not set
    # CONFIG_LOG_OUTPUT_FORMAT_CUSTOM_TIMESTAMP is not set
    # CONFIG_LOG_OUTPUT_FORMAT_DATE_TIMESTAMP is not set
    # CONFIG_LOG_OUTPUT_FORMAT_ISO8601_TIMESTAMP is not set
    # CONFIG_LOG_OUTPUT_FORMAT_LINUX_TIMESTAMP is not set
    # CONFIG_LOG_PRINTK_STATIC is not set
    # CONFIG_LOG_PROCESS_THREAD_CUSTOM_PRIORITY is not set
    # CONFIG_LOG_RUNTIME_FILTERING is not set
    # CONFIG_LOG_SPEED is not set
    # CONFIG_LOG_THREAD_ID_PREFIX is not set
    # CONFIG_LOG_TIMESTAMP_64BIT is not set
    # CONFIG_LOG_TIMESTAMP_USE_REALTIME is not set
    # CONFIG_LORA is not set
    # CONFIG_LVGL is not set
    # CONFIG_MAKEFILE_EXPORTS is not set
    # CONFIG_MBOX is not set
    # CONFIG_MCTP is not set
    # CONFIG_MCUBOOT_BOOTUTIL_LIB is not set
    # CONFIG_MDIO is not set
    # CONFIG_MEMC is not set
    # CONFIG_MEM_ATTR_HEAP is not set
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
    # CONFIG_MPSC_CLEAR_ALLOCATED is not set
    # CONFIG_MPU_ALLOW_FLASH_WRITE is not set
    # CONFIG_MPU_DISABLE_BACKGROUND_MAP is not set
    # CONFIG_MPU_LOG_LEVEL_DBG is not set
    # CONFIG_MPU_LOG_LEVEL_ERR is not set
    # CONFIG_MPU_LOG_LEVEL_INF is not set
    # CONFIG_MPU_LOG_LEVEL_OFF is not set
    # CONFIG_MPU_LOG_LEVEL_WRN is not set
    # CONFIG_MSPI is not set
    # CONFIG_MULTI_HEAP is not set
    # CONFIG_MULTI_LEVEL_INTERRUPTS is not set
    # CONFIG_MUX is not set
    # CONFIG_NETWORKING is not set
    # CONFIG_NET_BUF is not set
    # CONFIG_NET_DRIVERS is not set
    # CONFIG_NOINIT_SNIPPET_FIRST is not set
    # CONFIG_NONZERO_SPINLOCK_SIZE is not set
    # CONFIG_NO_OPTIMIZATIONS is not set
    # CONFIG_NO_RUNTIME_CHECKS is not set
    # CONFIG_NULL_POINTER_EXCEPTION_DETECTION_DWT is not set
    # CONFIG_NULL_POINTER_EXCEPTION_DETECTION_MPU is not set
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
    # CONFIG_PINCTRL_LOG_LEVEL_DBG is not set
    # CONFIG_PINCTRL_LOG_LEVEL_ERR is not set
    # CONFIG_PINCTRL_LOG_LEVEL_INF is not set
    # CONFIG_PINCTRL_LOG_LEVEL_OFF is not set
    # CONFIG_PINCTRL_LOG_LEVEL_WRN is not set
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
    # CONFIG_RESET_ON_FATAL_ERROR is not set
    # CONFIG_RETAINED_MEM is not set
    # CONFIG_RING_BUFFER is not set
    # CONFIG_RING_BUFFER_LARGE is not set
    # CONFIG_ROMSTART_RELOCATION_ROM is not set
    # CONFIG_RPMSG_SERVICE is not set
    # CONFIG_RTC is not set
    # CONFIG_RTIO is not set
    # CONFIG_RUNTIME_NMI is not set
    # CONFIG_SCHED_DEADLINE is not set
    # CONFIG_SCHED_MULTIQ is not set
    # CONFIG_SCHED_SCALABLE is not set
    # CONFIG_SCHED_THREAD_USAGE_ANALYSIS is not set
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
    # CONFIG_SIZE_OPTIMIZATIONS_AGGRESSIVE is not set
    # CONFIG_SMBUS is not set
    # CONFIG_SMF is not set
    # CONFIG_SOC_LOG_LEVEL_DBG is not set
    # CONFIG_SOC_LOG_LEVEL_ERR is not set
    # CONFIG_SOC_LOG_LEVEL_INF is not set
    # CONFIG_SOC_LOG_LEVEL_OFF is not set
    # CONFIG_SOC_LOG_LEVEL_WRN is not set
    # CONFIG_SPEED_OPTIMIZATIONS is not set
    # CONFIG_SPI is not set
    # CONFIG_SPSC_PBUF is not set
    # CONFIG_SRAM_SW_ISR_TABLE is not set
    # CONFIG_SRAM_VECTOR_TABLE is not set
    # CONFIG_STACK_GROWS_UP is not set
    # CONFIG_STACK_USAGE is not set
    # CONFIG_STATIC_INIT_GNU is not set
    # CONFIG_STATS is not set
    # CONFIG_STD_C23 is not set
    # CONFIG_STEPPER is not set
    # CONFIG_STM32_ENABLE_DEBUG_SLEEP_STOP is not set
    # CONFIG_STM32_XSPIM is not set
    # CONFIG_STREAM_FLASH is not set
    # CONFIG_SW_VECTOR_RELAY is not set
    # CONFIG_SYMTAB is not set
    # CONFIG_SYSCON is not set
    # CONFIG_SYSTEM_CLOCK_HW_CYCLES_PER_SEC_RUNTIME_UPDATE is not set
    # CONFIG_SYSTEM_CLOCK_SLOPPY_IDLE is not set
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
    # CONFIG_SYS_HEAP_LOG_LEVEL_DBG is not set
    # CONFIG_SYS_HEAP_LOG_LEVEL_ERR is not set
    # CONFIG_SYS_HEAP_LOG_LEVEL_INF is not set
    # CONFIG_SYS_HEAP_LOG_LEVEL_OFF is not set
    # CONFIG_SYS_HEAP_LOG_LEVEL_WRN is not set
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
    # CONFIG_THREAD_ANALYZER_AUTO is not set
    # CONFIG_THREAD_ANALYZER_LOG_LEVEL_DBG is not set
    # CONFIG_THREAD_ANALYZER_LOG_LEVEL_ERR is not set
    # CONFIG_THREAD_ANALYZER_LOG_LEVEL_INF is not set
    # CONFIG_THREAD_ANALYZER_LOG_LEVEL_OFF is not set
    # CONFIG_THREAD_ANALYZER_LOG_LEVEL_WRN is not set
    # CONFIG_THREAD_ANALYZER_PRINT_THREAD_PRIORITY is not set
    # CONFIG_THREAD_ANALYZER_STACK_SAFETY is not set
    # CONFIG_THREAD_ANALYZER_USE_LOG is not set
    # CONFIG_THREAD_CUSTOM_DATA is not set
    # CONFIG_THREAD_NAME is not set
    # CONFIG_THREAD_RUNTIME_STACK_SAFETY is not set
    # CONFIG_THREAD_RUNTIME_STATS_USE_TIMING_FUNCTIONS is not set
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
    # CONFIG_TRAP_UNALIGNED_ACCESS is not set
    # CONFIG_UAOL is not set
    # CONFIG_UART_ASYNC_RX_HELPER is not set
    # CONFIG_UART_CONSOLE_DEBUG_SERVER_HOOKS is not set
    # CONFIG_UART_CONSOLE_LOG_LEVEL_DBG is not set
    # CONFIG_UART_CONSOLE_LOG_LEVEL_ERR is not set
    # CONFIG_UART_CONSOLE_LOG_LEVEL_INF is not set
    # CONFIG_UART_CONSOLE_LOG_LEVEL_OFF is not set
    # CONFIG_UART_CONSOLE_LOG_LEVEL_WRN is not set
    # CONFIG_UART_CONSOLE_MCUMGR is not set
    # CONFIG_UART_DRV_CMD is not set
    # CONFIG_UART_INTERRUPT_DRIVEN is not set
    # CONFIG_UART_LINE_CTRL is not set
    # CONFIG_UART_LOG_LEVEL_DBG is not set
    # CONFIG_UART_LOG_LEVEL_ERR is not set
    # CONFIG_UART_LOG_LEVEL_INF is not set
    # CONFIG_UART_LOG_LEVEL_OFF is not set
    # CONFIG_UART_LOG_LEVEL_WRN is not set
    # CONFIG_UART_MCUMGR is not set
    # CONFIG_UART_NPCX_FIFO_EX is not set
    # CONFIG_UART_STM32_ABNORMAL_RTS_ERRATUM_WORKAROUND is not set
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
    # CONFIG_USERSPACE is not set
    # CONFIG_USE_DT_CODE_PARTITION is not set
    # CONFIG_USE_SEGGER_RTT is not set
    # CONFIG_USE_SWITCH is not set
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
    # CONFIG_WORD_GRANULAR_ACCESS is not set
    # CONFIG_WORKQUEUE_WORK_TIMEOUT is not set
    # CONFIG_WUC is not set
    # CONFIG_ZBUS is not set
    # CONFIG_ZERO_LATENCY_IRQS is not set
    # CONFIG_ZMS is not set
    # CONFIG_ZTEST is not set
    # CONFIG_ZTEST_BENCHMARK is not set
    # CONFIG_ZTEST_MOCKING is not set
    # CONFIG_ZTRESS is not set
    # CONFIG_ZVFS is not set
    # CONFIG_ZVFS_OPEN_IGNORE_MIN is not set
