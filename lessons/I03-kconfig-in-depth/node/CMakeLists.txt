# The node module: what Zephyr's build adds from this repository.
zephyr_include_directories(include)
add_subdirectory_ifdef(CONFIG_NODE_PAYLOAD lib/payload)
add_subdirectory_ifdef(CONFIG_NODE_UPLINK lib/uplink)
