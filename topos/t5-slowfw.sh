#!/bin/bash
# t5-slowfw.sh - the device of t1, with a Transfer FW that takes forty
# seconds.
#
# Needs qemu/0006-*.patch. The kernel polls for a Transfer FW for
# thirty seconds, QEMU completes one in two: on this device the poll
# times out with hardware still at it for ten more seconds.
BG_TESTS_DIR="$(dirname "$(dirname "$(readlink -f "$0")")")"
source "$BG_TESTS_DIR/topo-lib.sh"

launch_qemu \
	-object memory-backend-ram,id=m0,size=1G \
	-device pxb-cxl,bus_nr=12,bus=pcie.0,id=cxl.1 \
	-device cxl-rp,port=0,bus=cxl.1,id=rp0,chassis=0,slot=2 \
	-device cxl-type3,bus=rp0,volatile-memdev=m0,id=mem0,x-fw-transfer-ms=40000 \
	-M cxl-fmw.0.targets.0=cxl.1,cxl-fmw.0.size=4G
