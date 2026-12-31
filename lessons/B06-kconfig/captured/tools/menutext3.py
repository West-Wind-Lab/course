"""menuconfig's fixed texts and dialogs for B06, taken from Zephyr's own
menuconfig.py (help lines, the int input dialog, the range check, the quit
dialog), for the native_sim build. Run with the menuconfig target's env."""
import inspect
import os
import re
import sys
sys.path.insert(0, "/opt/zephyrproject/zephyr/scripts/kconfig")
import menuconfig as mc
from kconfiglib import TYPE_TO_STR, Kconfig

kconf = Kconfig(sys.argv[1], warn=False)
kconf.load_config(os.environ["KCONFIG_CONFIG"])
mc._kconf = kconf
print("==== main help lines")
print("\n".join(mc._MAIN_HELP_LINES))
print("==== info help lines")
print("\n".join(mc._INFO_HELP_LINES))
sym = kconf.syms["LOG_DEFAULT_LEVEL"]
node = sym.nodes[0]
print("==== input dialog title (_change_node)")
print("{} ({})".format(node.prompt[0], TYPE_TO_STR[sym.orig_type]))
print("==== input dialog info (_range_info)")
print(mc._range_info(sym))
print("==== error for 7 (_check_valid's message)")
src = inspect.getsource(mc._check_valid)
fmt = re.search(r'_error\("(\{\} is outside the range \{\}-\{\})"', src).group(1)
low, high, _, _ = sym.ranges[0]
print(fmt.format("7", low.str_value, high.str_value))
print("==== quit dialog (_quit_dialog)")
src = inspect.getsource(mc._quit_dialog)
print(re.search(r'"Quit",\s*"( Save configuration\?)\\n"', src).group(1))
print("(Y)es  (N)o  (C)ancel")
