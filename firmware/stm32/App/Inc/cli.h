#pragma once

#include "app_config.h"

#ifdef __cplusplus
extern "C" {
#endif

void Cli_Init(vd_settings_t *settings);
void Cli_Poll(void); /* call from main loop */
void Cli_PrintStatus(void);

#ifdef __cplusplus
}
#endif
