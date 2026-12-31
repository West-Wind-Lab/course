# syntax=docker/dockerfile:1
# ===========================================================================
# The Docker image of the West Wind Lab course: everything the lessons need.
#
#   docker build -t westwind docker              makes it, once (about 9 GB)
#   docker run -it --rm -v .:/work westwind      a shell in which west works;
#                                                this folder is /work in it
#   docker exec -it NAME shell                   a second one, beside it
#
# In it:
#   Zephyr 4.5.0 in /opt/zephyrproject, with the modules the lessons need
#   the Zephyr SDK 1.0.1, with the compilers for the NUCLEO-F401RE
#     (arm-zephyr-eabi) and the ESP32 (xtensa-espressif_esp32_zephyr-elf),
#     OpenOCD and QEMU
#   Espressif's QEMU, BabbleSim (Bluetooth without a radio), a small network
#     (dnsmasq, Mosquitto), a screen without a monitor (Xvfb)
#   west, Twister, esptool, imgtool and smpmgr
#
# The downloads are checked against their checksums. The image is for x86-64
# processors; on Apple silicon add --platform linux/amd64 to build and run.
# ===========================================================================

FROM debian:trixie-slim

ARG ZEPHYR_REF=v4.5.0
ARG SDK_VERSION=1.0.1
ARG SDK_URL=https://github.com/zephyrproject-rtos/sdk-ng/releases/download/v${SDK_VERSION}

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates git wget xz-utils file make \
      cmake ninja-build gperf device-tree-compiler dfu-util \
      gcc g++ gcc-multilib g++-multilib \
      python3 python3-venv python3-dev libmagic1 \
 && rm -rf /var/lib/apt/lists/*

# ---- Zephyr SDK: the minimal bundle plus two toolchains ------------------
ADD --checksum=sha256:ca9bc0ff66fafca1dac9d592a36d953cf16d096a9d09b1c0357f021cf9f6a7eb \
    ${SDK_URL}/zephyr-sdk-${SDK_VERSION}_linux-x86_64_minimal.tar.xz /tmp/sdk/
ADD --checksum=sha256:21b85981cb5a1818d9bc53d82af80f208946ec038b982ff1907287572ed3a634 \
    ${SDK_URL}/toolchain_gnu_linux-x86_64_arm-zephyr-eabi.tar.xz /tmp/sdk/
ADD --checksum=sha256:39f6bc4cd6d542b41a5189fb71869eea19bd54e73733d16f58d6615f3f7d66ae \
    ${SDK_URL}/toolchain_gnu_linux-x86_64_xtensa-espressif_esp32_zephyr-elf.tar.xz /tmp/sdk/
# setup.sh would download the same archives into gnu/; unpacking them there
# by hand keeps the checksums. ZEPHYR_SDK_INSTALL_DIR replaces its CMake
# package registration (which would write to a home directory).
RUN tar -xJf /tmp/sdk/zephyr-sdk-${SDK_VERSION}_linux-x86_64_minimal.tar.xz -C /opt \
 && mkdir -p /opt/zephyr-sdk-${SDK_VERSION}/gnu \
 && for t in /tmp/sdk/toolchain_gnu_*.tar.xz; do \
      tar -xJf "$t" -C /opt/zephyr-sdk-${SDK_VERSION}/gnu; done \
 && rm -rf /tmp/sdk
ENV ZEPHYR_SDK_INSTALL_DIR=/opt/zephyr-sdk-${SDK_VERSION}

# ---- Zephyr and its modules ---------------------------------------------
ENV VIRTUAL_ENV=/opt/venv \
    PATH=/opt/venv/bin:$PATH \
    ZEPHYR_BASE=/opt/zephyrproject/zephyr
# The workspace belongs to root and the builds run as you: without
# safe.directory, git refuses it and the boot banner loses its version.
RUN git config --system --add safe.directory '*' \
 && git clone --depth 1 --branch "${ZEPHYR_REF}" \
      https://github.com/zephyrproject-rtos/zephyr.git /opt/zephyrproject/zephyr \
 && python3 -m venv /opt/venv \
 && pip install --no-cache-dir -r /opt/zephyrproject/zephyr/scripts/requirements-base.txt

WORKDIR /opt/zephyrproject
RUN west init -l zephyr \
 && west config manifest.project-filter -- \
      '-.*,+cmsis,+cmsis_6,+hal_stm32,+hal_espressif,+picolibc,+mcuboot,+segger' \
 && west update --narrow -o=--depth=1 \
 && west blobs fetch hal_espressif \
 && west list -f '{name:16} {path}'
# The two modules' own Python needs: esptool (the ESP32 image) and imgtool
# (MCUboot). Without -m it would also install Zephyr's test and compliance
# tools, OpenCV among them: 1.6 GB more.
RUN west packages -m hal_espressif -m mcuboot pip --install

# ---- Host tools and crypto modules (added last: the layers above, and so
# the modules every earlier lesson was built with, stay as they were) -----
# The minimal bundle carries the host tools as an installer: OpenOCD, and
# QEMU for each architecture. Zephyr finds them through the SDK.
RUN cd "${ZEPHYR_SDK_INSTALL_DIR}/hosttools" \
 && ./zephyr-sdk-x86_64-hosttools-standalone-0.10.sh -y -d . \
 && rm zephyr-sdk-x86_64-hosttools-standalone-0.10.sh
# MCUboot's signatures and the ESP32's Wi-Fi need both modules.
RUN west config manifest.project-filter -- \
      '-.*,+cmsis,+cmsis_6,+hal_stm32,+hal_espressif,+picolibc,+mcuboot,+segger,+mbedtls,+tf-psa-crypto' \
 && west update --narrow -o=--depth=1 mbedtls tf-psa-crypto \
 && west list -f '{name:16} {path}'

# Twister's own Python needs (since 2026-12-23, for I15): the four it imports,
# not requirements-run-test.txt, which brings pyOCD and OpenCV. Last again,
# so nothing above changes.
RUN pip install --no-cache-dir natsort==8.4.0 ply==3.11 junitparser==4.0.2 pytest==9.0.3

# ---- Updates (since 2026-12-23, for I17); last again -----------------------
# Espressif's QEMU, which runs MCUboot and writes the ESP32's flash (the SDK's
# QEMU has no ESP32). Release and checksum as in ESP-IDF v6.1.1's tools.json.
# Zephyr looks in ESPRESSIF_QEMU_PATH first.
ARG ESP_QEMU=esp_develop_9.2.2_20260417
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      libpixman-1-0 libgcrypt20 libsdl2-2.0-0 libslirp0 \
 && rm -rf /var/lib/apt/lists/* \
 && wget -q -O /tmp/qemu.tar.xz "https://github.com/espressif/qemu/releases/download/esp-develop-9.2.2-20260417/qemu-xtensa-softmmu-${ESP_QEMU}-x86_64-linux-gnu.tar.xz" \
 && echo "0eecb2a34a5586c0e59110f77b9343b7b336e82fdb0e1a30e1dc1bab8a547e35  /tmp/qemu.tar.xz" | sha256sum -c - \
 && mkdir -p /opt/qemu-xtensa \
 && tar -xJf /tmp/qemu.tar.xz -C /opt/qemu-xtensa --strip-components=1 \
 && rm /tmp/qemu.tar.xz
ENV ESPRESSIF_QEMU_PATH=/opt/qemu-xtensa/bin
# MCUmgr's messages need zcbor; smpmgr is the PC's side of an update.
RUN west config manifest.project-filter -- \
      '-.*,+cmsis,+cmsis_6,+hal_stm32,+hal_espressif,+picolibc,+mcuboot,+segger,+mbedtls,+tf-psa-crypto,+zcbor' \
 && west update --narrow -o=--depth=1 zcbor \
 && west list -f '{name:16} {path}'
RUN pip install --no-cache-dir smpmgr==0.20.3

# ---- A small network (since 2026-12-23, for I18); last again ----------------
# The PC's side of native_sim's virtual network card: ip makes the card,
# dnsmasq gives addresses and names, nc receives. Used only in containers with
# a network of their own (--network none --cap-add NET_ADMIN).
RUN apt-get update \
 && apt-get install -y --no-install-recommends iproute2 dnsmasq-base netcat-openbsd \
 && rm -rf /var/lib/apt/lists/*
# For I19: an MQTT broker and its command-line client, and an HTTP client.
RUN apt-get update \
 && apt-get install -y --no-install-recommends mosquitto mosquitto-clients curl \
 && rm -rf /var/lib/apt/lists/*

# ---- Bluetooth in the simulator (since 2026-12-23, for I20); last again -----
# BabbleSim simulates the radio between several programs; the board nrf52_bsim
# runs Zephyr's own Bluetooth stack and controller on it (needs Nordic's HAL
# and hardware models). Revisions from Zephyr 4.5's manifest.
WORKDIR /opt/zephyrproject
RUN west config manifest.group-filter -- +babblesim \
 && west config manifest.project-filter -- \
      '-.*,+cmsis,+cmsis_6,+hal_stm32,+hal_espressif,+picolibc,+mcuboot,+segger,+mbedtls,+tf-psa-crypto,+zcbor,+hal_nordic,+babblesim.*,+bsim,+nrf_hw_models' \
 && west update --narrow -o=--depth=1 hal_nordic nrf_hw_models bsim \
      $(west list -f '{name}' | grep '^babblesim_') \
 && west list -f '{name:45} {path}' \
 && make -C tools/bsim everything -j 2
ENV BSIM_OUT_PATH=/opt/zephyrproject/tools/bsim \
    BSIM_COMPONENTS_PATH=/opt/zephyrproject/tools/bsim/components

# ---- A display on the PC (since 2026-12-23, for I21); last again -------------
# native_sim/native/64 draws Zephyr's display in a window with SDL; Xvfb is a
# screen without a monitor, and ImageMagick takes its picture. LVGL draws
# letters and charts; revision from Zephyr 4.5's manifest.
RUN apt-get update \
 && apt-get install -y --no-install-recommends libsdl2-dev pkg-config xvfb imagemagick \
 && rm -rf /var/lib/apt/lists/*
RUN west config manifest.project-filter -- "$(west config manifest.project-filter),+lvgl" \
 && west update --narrow -o=--depth=1 lvgl \
 && west list -f '{name:45} {path}'

# ---- For the course's viewers (since 2026-12-29, for B02); last again --------
#   docker run -it --rm -v .:/work westwind      a shell in which west works
#   docker exec -it NAME shell                   a second one, beside it
# Zephyr keeps a small cache: its folder must exist, and be writable for all.
# VS Code works in the box as the user "you" (.devcontainer/devcontainer.json).
ENV XDG_CACHE_HOME=/var/cache/zephyr HOME=/home/you
RUN mkdir -m 1777 /var/cache/zephyr /home/you \
 && useradd --uid 1000 --home-dir /home/you --no-create-home --shell /bin/bash --groups dialout,plugdev you \
 && printf '%s\n' "PS1='(docker) \\w\\$ '" "alias ls='ls --color=auto'" > /home/you/.bashrc
COPY --chmod=755 <<'EOF' /usr/local/bin/shell
#!/bin/bash
# Started as root, go on as the owner of /work: what you build belongs to you.
[ $# -gt 0 ] || set -- bash
if [ "$(id -u)" = 0 ]; then
  read -r uid gid < <(stat -c '%u %g' /work)
  if [ "$uid" != 0 ]; then
    getent passwd "$uid" > /dev/null || echo "you:x:$uid:$gid::/home/you:/bin/bash" >> /etc/passwd
    # A board given with --device: these are the container's own device files,
    # not the computer's (a mounted /dev/bus/usb is, and stays as it is).
    if ! mountpoint -q /dev/bus/usb; then
      find /dev/bus/usb /dev/ttyACM* /dev/ttyUSB* -type c -exec chmod a+rw {} + 2> /dev/null
    fi
    # The network lessons start with --cap-add NET_ADMIN: keep that right.
    caps=()
    if setpriv --dump | grep -q '^Capability bounding set:.*net_admin'; then
      caps=(--inh-caps +net_admin --ambient-caps +net_admin)
    fi
    exec setpriv --reuid "$uid" --regid "$gid" --clear-groups "${caps[@]}" "$@"
  fi
fi
exec "$@"
EOF
ENTRYPOINT ["shell"]
CMD ["bash"]

WORKDIR /work
