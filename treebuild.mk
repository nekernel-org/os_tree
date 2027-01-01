# // ============================================================= //
# // Ne.app NeANT OS Tree.
# // Copyright (C) 2026-2027, Amlal El Mahrouss and Ne.app, licensed under BSD-3 license.
# // ============================================================= //

# COPY TO RSL!

CC=clang++

.PHONY: cc_ver
cc_ver: all
	$(CC) --version

.PHONY: all
all:
	cd EXTERNAL_HEADERS/RSL && make all

# EOF
