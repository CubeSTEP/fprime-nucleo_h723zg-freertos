# Force the visibility of the STM32H723ZG FreeRTOS config file
add_compile_options(-include "${CMAKE_CURRENT_LIST_DIR}/STM32H723ZG/Core/Inc/FreeRTOSConfig.h")

set(FREERTOS_PATH "${CMAKE_CURRENT_LIST_DIR}/STM32H723ZG/Middlewares/Third_Party/FreeRTOS/Source")
set(H7_CORE "${CMAKE_CURRENT_LIST_DIR}/STM32H723ZG/Core/")
set(H7_DRIVERS "${CMAKE_CURRENT_LIST_DIR}/STM32H723ZG/Drivers")

include_directories(
	${FREERTOS_PATH}/include/*.h
	${H7_CORE}/Inc/*.h
	${H7_DRIVERS}/BSP/STM32H7xx_Nucleo/*.h
	${H7_DRIVERS}/CMSIS/Include/*.h
	${H7_DRIVERS}/STM32H7xx_HAL_Driver/Inc/*.h
	${H7_DRIVERS}/CMSIS/Device/ST/STM32H7xx/Include/*.h
)

file(GLOB FREERTOS_SOURCE_FILES
	${FREERTOS_PATH}/*.c
	${FREERTOS_PATH}/CMSIS_RTOS_V2/*.c
	${FREERTOS_PATH}/portable/GCC/ARM_CM4F/*.c
	${FREERTOS_PATH}/portable/MemMang/*.c
	${H7_DRIVERS}/BSP/STM32H7xx_Nucleo/*.c
	${H7_DRIVERS}/STM32H7xx_HAL_Driver/Src/*.c
)

register_fprime_library(
	FreeRTOS
	SOURCES ${FREERTOS_SOURCE_FILES}
)
