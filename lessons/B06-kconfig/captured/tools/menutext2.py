"""Real menuconfig screen text for B06, without curses: menu lines
(_node_str), menu paths, jump-to matches and symbol info (_info_str), read
with Zephyr's own menuconfig.py functions from the build's .config.
Run with the environment of the build's menuconfig target."""
import os
import re
import sys
sys.path.insert(0, "/opt/zephyrproject/zephyr/scripts/kconfig")
import menuconfig as mc
from kconfiglib import Kconfig

kconf = Kconfig(sys.argv[1], warn=False)
kconf.load_config(os.environ["KCONFIG_CONFIG"])
mc._kconf = kconf
mc._show_all = mc._show_name = mc._show_help = False
print("SYMBOLS", len(kconf.unique_defined_syms), "CHOICES", len(kconf.unique_choices))
print("TITLE", kconf.mainmenu_text)

def find(parent, prompt):
    for n in mc._shown_nodes(parent):
        if n.prompt and n.prompt[0] == prompt:
            return n
    raise SystemExit(f"no {prompt}")

def show(menu, label):
    print(f"==== {label}")
    for n in mc._shown_nodes(menu):
        print(repr(mc._node_str(n)))

def jump(text):
    print(f"==== jump-to '{text}'")
    searches = [re.compile(r).search for r in text.lower().split()]
    for node in mc._sorted_sc_nodes():
        sc = node.item
        if all((sc.name and s(sc.name.lower())) or (node.prompt and s(node.prompt[0].lower()))
               for s in searches):
            line = mc._name_and_val_str(sc)
            if node.prompt:
                line += ' "{}"'.format(node.prompt[0])
            print(repr(line))

top = kconf.top_node
sub = find(top, "Subsystems and OS Services")
logm = find(sub, "Logging")
show(logm, "Logging menu")
lvl = None
for n in mc._shown_nodes(logm):
    if n.prompt and n.prompt[0] == "Logging levels filtering":
        lvl = n
show(lvl, "Logging levels filtering")
mc._show_name = True
show(logm, "Logging menu, show-name (C)")
mc._show_name = False
jump("LOG_DEFAULT")
jump("THREAD_ANALYZER")
print("==== info LOG_DEFAULT_LEVEL")
print(mc._info_str(kconf.syms["LOG_DEFAULT_LEVEL"].nodes[0]))
mc._show_all = True
for n in mc._shown_nodes(sub):
    if n.prompt and n.prompt[0] == "System Monitoring Options":
        show(n, "System Monitoring Options, show-all")
mc._show_all = False
kconf.syms["LOG"].set_value("n")
show(logm, "Logging menu after Space on Logging (LOG=n, not saved)")
