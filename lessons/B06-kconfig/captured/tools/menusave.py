"""Do what menuconfig does when you set a value and press S: load the
build's .config, change one symbol, write .config back (menuconfig's
_try_save(_kconf.write_config, ...)). Run with the menuconfig target's env."""
import os
import sys
sys.path.insert(0, "/opt/zephyrproject/zephyr/scripts/kconfig")
from kconfiglib import Kconfig

kconf = Kconfig(sys.argv[1], warn=False)
print(kconf.load_config(os.environ["KCONFIG_CONFIG"]))
name, value = sys.argv[2], sys.argv[3]
kconf.syms[name].set_value(value)
print(name, "=", kconf.syms[name].str_value)
print(kconf.write_config(os.environ["KCONFIG_CONFIG"]))
