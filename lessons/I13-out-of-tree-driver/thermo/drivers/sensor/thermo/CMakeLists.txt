zephyr_library()
zephyr_library_sources(thermo.c)
zephyr_library_sources_ifdef(CONFIG_THERMO_EMUL thermo_emul.c)
