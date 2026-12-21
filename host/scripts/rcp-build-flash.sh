#!/usr/bin/env bash
# Run on the WORKSTATION (NCS v3.4.1 toolchain)
# Build and flash the the OpenThread Radio Co-Processor (RCP)
# firmware onto the nRF54L15 development kit.
set -euo pipefail

NCS_ROOT="${NCS_ROOT:-$HOME/ncs/v3.4.1}"
BOARD=nrf54l15dk/nrf54l15/cpuapp
BUILD_DIR=/tmp/buranbrew-rcp-build
RCP_TX_POWER_="${RCP_TX_POWER:-8}"   # +8 dBm (nRF54L15 max)

cd "$NCS_ROOT"
west build -p always -d "$BUILD_DIR" -b "$BOARD" nrf/samples/openthread/coprocessor \
  -- -DCONFIG_OPENTHREAD_DEFAULT_TX_POWER="$RCP_TX_POWER"
west flash -d "$BUILD_DIR"

echo
echo "RCP flash finished. Plug the DK into the Pi"
