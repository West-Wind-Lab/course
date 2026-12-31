"""menuconfig's screen text for video 21 (I03), without curses: the menu
lines on the way to the node module's options and its symbols' information
pages, printed by Zephyr's own menuconfig.py functions (_shown_nodes,
_node_str, _info_str) from a build's .config, with the menu's title and
its key help lines. capture.sh runs it with the
environment of that build's menuconfig target (KCONFIG_CONFIG and the rest),
in place of menuconfig.py."""
import os
import sys

sys.path.insert(0, os.path.join(os.environ["ZEPHYR_BASE"], "scripts", "kconfig"))
import menuconfig as mc  # noqa: E402
from kconfiglib import Kconfig  # noqa: E402

kconf = Kconfig(sys.argv[1], warn=False)
kconf.load_config(os.environ["KCONFIG_CONFIG"])
mc._kconf = kconf
mc._show_all = mc._show_name = mc._show_help = False


def find(menu, start):
    """The shown entry of `menu` whose prompt starts with `start`."""
    for node in mc._shown_nodes(menu):
        if node.prompt and node.prompt[0].startswith(start):
            return node
    raise SystemExit(f"no entry starting {start!r}")


def show(menu, path):
    print(f"==== {path}")
    for node in mc._shown_nodes(menu):
        print(repr(mc._node_str(node)))


print("TITLE", kconf.mainmenu_text)
print("==== main help lines")
print("\n".join(mc._MAIN_HELP_LINES))
modules = find(kconf.top_node, "Modules")
show(modules, "(Top) -> Modules")
node_dir = find(modules, "node (")
show(node_dir, f"(Top) -> Modules -> {node_dir.prompt[0]}")
node_menu = find(node_dir, "Node")
show(node_menu, f"(Top) -> Modules -> {node_dir.prompt[0]} -> Node")
payload = kconf.syms["NODE_PAYLOAD"].nodes[0]
show(payload, f"... -> Node -> {payload.prompt[0]}")
for name in ("NODE_PAYLOAD_DECIMALS", "NODE_UPLINK", "NODE_PERIOD_MS"):
    print(f"==== information page: {name}")
    print(mc._info_str(kconf.syms[name].nodes[0]))
