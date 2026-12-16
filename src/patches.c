#include "firmware_api.h"

/*
 * Bafang M510RS Custom C Patch Template
 *
 * How to hook an existing firmware function:
 *   1. Write your C hook function below (keeping the exact same ABI/arguments).
 *   2. Register the hook in src/hooks.json, e.g.:
 *        {
 *          "hooks": [
 *            { "target": "0x0801ABD4", "replacement": "my_state_machine_hook", "mode": "trampoline" }
 *          ]
 *        }
 *   3. Build and pack with:
 *        python tools/build_patch.py
 *
 * NOTE: Functions placed in flash append space (0x080304F8+) execute directly from Flash
 * without needing SRAM relocation. Avoid mutable static/global variables with non-zero
 * initializers in patch C code (use const or stack variables, or reuse existing SRAM slots),
 * because Keil's __scatterload only initializes the original .data/.bss regions.
 */

void my_example_hook(void) {
    /* Call original helper via build/symbols.ld */
    iwdg_feed();
}
