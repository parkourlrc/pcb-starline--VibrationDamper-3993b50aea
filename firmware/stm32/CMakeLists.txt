cmake_minimum_required(VERSION 3.16)
project(VibrationDamper C)

set(TOOLCHAIN "host" CACHE STRING "host or arm")

set(APP_SRC
  App/Src/estimator.c
  App/Src/canceller.c
  App/Src/drv8874.c
  App/Src/imu_icm42688.c
  App/Src/adc_current.c
  App/Src/safety.c
  App/Src/cli.c
  App/Src/app.c
)

include_directories(
  App/Inc
  Platform/Inc
)

if(TOOLCHAIN STREQUAL "host")
  add_executable(vd_host_tests
    Tests/test_estimator.c
    App/Src/estimator.c
    App/Src/canceller.c
  )
  add_executable(vd_host_app
    Core/Src/main.c
    ${APP_SRC}
    Platform/Src/platform_host.c
  )
  if(NOT WIN32)
    target_link_libraries(vd_host_tests m)
    target_link_libraries(vd_host_app m)
  endif()
else()
  message(STATUS "ARM build expects CubeMX-generated HAL in Core/Drivers — open VibrationDamper.ioc first")
  add_library(vd_app ${APP_SRC} Platform/Src/platform_stm32.c)
endif()
