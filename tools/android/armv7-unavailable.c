/*
 * GI99 ARMv7 hybrid compatibility launcher.
 * The upstream bundled Alpine/PRoot runtime is AArch64-only. These tiny
 * ARMv7 executables make the universal APK installable on 32-bit Android
 * without pretending that the AArch64 sandbox can run on an ARMv7 process.
 * SandboxState detects the missing arm64-v8a ABI and disables sandbox tools.
 */
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    const char *name = (argc > 0 && argv && argv[0]) ? argv[0] : "GI99 native helper";
    fprintf(stderr,
        "GI99: %s is unavailable in the ARMv7 compatibility build. "
        "The bundled Linux sandbox requires a 64-bit ARM runtime. "
        "Use Termux separately for shell/Python/Node tasks; AI chat, "
        "providers, browser, memory, skills and file features remain available.\n",
        name);
    return 125;
}
