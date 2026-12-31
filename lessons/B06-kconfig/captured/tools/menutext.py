"""Print what Zephyr's menuconfig would draw, without curses: menu lines
(_node_str), menu paths and symbol info (_info_str), from the build's
.config. Run with the environment of the build's menuconfig target."""
import sys
sys.path.insert(0, "/opt/zephyrproject/zephyr/scripts/kconfig")
import menuconfig as mc
from kconfiglib import Kconfig, Symbol, MENU

kconf = Kconfig(sys.argv[1], warn=False)
kconf.load_config(__import__("os").environ["KCONFIG_CONFIG"])
mc._kconf = kconf
mc._show_all = False
mc._show_name = False
mc._show_help = False

def show(menu, title, limit=60):
    print(f"==== menu: {title}")
    print(mc._menu_path_info(menu.list) if menu.list else "")
    for n in mc._shown_nodes(menu)[:limit]:
        print(repr(mc._node_str(n)))

print("TITLE", kconf.mainmenu_text)
show(kconf.top_node, "top")
def find_menu(parent, prompt):
    for n in mc._shown_nodes(parent):
        if n.prompt and n.prompt[0] == prompt:
            return n
    raise SystemExit(f"no {prompt}")
subsys = find_menu(kconf.top_node, "Subsystems and OS Services")
show(subsys, "Subsystems and OS Services")
logm = find_menu(subsys, "Logging")
show(logm, "Logging")
for name in sys.argv[2:]:
    sym = kconf.syms[name]
    for node in sym.nodes:
        print(f"==== info {name} (visible={mc._visible(node)})")
        print("node_str:", repr(mc._node_str(node)))
        print("path:", mc._menu_path_info(node))
        print(mc._info_str(node))
