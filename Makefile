all := libnd-level

LDLIBS-libnd-level := -lxylem

FOLDER := nd


# macOS ld rejects undefined symbols in shared libs, but WARN needs
# stllog: an engine-provided function pointer resolved at dlopen (Linux
# allows this by default). dynamic_lookup is the Darwin equivalent.
LDFLAGS-libnd-level-Darwin += -undefined dynamic_lookup
LDLIBS-libnd-level-Windows := -lstele
LDFLAGS-libnd-level-Windows := -Wl,--export-all-symbols

-include ttypt/include.mk
