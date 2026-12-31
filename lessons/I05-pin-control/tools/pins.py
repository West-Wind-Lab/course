"""pins.py BUILD_DIR [--all]: the STM32 pins a build's devicetree gives
away, read from BUILD_DIR/zephyr/edt.pickle (the devicetree the build used,
as Zephyr's edtlib parsed it). For every enabled node: the pins of each
pinctrl state (the pinmux of each pin configuration node it points to) and
the pins of each *-gpios property. Prints the pins that more than one node
uses (a node naming its own pin twice, like an I2C bus with its recovery
GPIOs, is one user), or every pin with --all. Run it with Zephyr's python-devicetree on the
path, as capture.sh does."""
import os
import pickle
import sys
from collections import defaultdict

sys.path.insert(0, os.path.join(os.environ["ZEPHYR_BASE"], "scripts", "dts",
                                "python-devicetree", "src"))

# include/zephyr/dt-bindings/pinctrl/stm32-pinctrl.h
PORT_SHIFT, PORT_MASK = 9, 0x1F
LINE_SHIFT, LINE_MASK = 5, 0xF
MODE_MASK = 0x1F
MODES = {0x10: "analog", 0x11: "gpio"}  # below 0x10: the alternate function


def pin_name(pinmux: int) -> str:
    port = chr(ord("A") + ((pinmux >> PORT_SHIFT) & PORT_MASK))
    return f"P{port}{(pinmux >> LINE_SHIFT) & LINE_MASK}"


def who(node) -> str:
    return node.labels[0] if node.labels else node.path


def main() -> None:
    build, show_all = sys.argv[1], "--all" in sys.argv[2:]
    with open(os.path.join(build, "zephyr", "edt.pickle"), "rb") as f:
        edt = pickle.load(f)
    users = defaultdict(list)
    for node in edt.nodes:
        if node.status != "okay":
            continue
        for state in node.pinctrls:
            for conf in state.conf_nodes:
                if "pinmux" in conf.props:
                    values = conf.props["pinmux"].val  # one int on STM32, a list elsewhere
                    for value in values if isinstance(values, list) else [values]:
                        mode = value & MODE_MASK
                        mode = MODES.get(mode, f"AF{mode}")
                        users[pin_name(value)].append(
                            (node, f"{who(node)} (pinctrl {state.name}: {conf.name}, {mode})"))
        for prop in node.props.values():
            if prop.type == "phandle-array" and prop.name.endswith("gpios"):
                for entry in prop.val:
                    if entry is None or "pin" not in entry.data:
                        continue
                    port = who(entry.controller).replace("gpio", "").upper()
                    users[f"P{port}{entry.data['pin']}"].append((node, f"{who(node)} ({prop.name})"))
    order = sorted(users, key=lambda p: (p[1], int(p[2:])))
    shown = [p for p in order if show_all or len({id(n) for n, _ in users[p]}) > 1]
    for pin in shown:
        print(f"{pin:5} " + "  |  ".join(text for _, text in users[pin]))
    if not shown:
        print("no pin has more than one node")


main()
