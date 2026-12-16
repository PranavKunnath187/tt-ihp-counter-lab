#!/bin/sh
set -eu
mkdir -p build
lib=build/cells.lib
if [ ! -s "$lib" ]; then
 curl -fsSL https://raw.githubusercontent.com/IHP-GmbH/IHP-Open-PDK/e73adb4045731ddec21634146d536380057f6a26/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/lib/sg13cmos5l_stdcell_typ_1p20V_25C.lib -o "$lib"
fi
yosys -l build/log -p "read_verilog src/project.v; synth -top tt_um_pk_counter8 -noabc; dfflibmap -liberty $lib; abc -liberty $lib; clean; write_verilog -noattr build/mapped.v; stat -liberty $lib"
