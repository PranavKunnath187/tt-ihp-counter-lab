#!/bin/sh
set -eu
for name in udp stdcell; do
 file=sg13cmos5l_$name.v
 curl -fsSL https://raw.githubusercontent.com/IHP-GmbH/IHP-Open-PDK/e73adb4045731ddec21634146d536380057f6a26/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/verilog/$file -o build/$file
done
root=$PWD
cd test
make SIM_BUILD=sim_build/mapped VERILOG_SOURCES="$root/build/sg13cmos5l_udp.v $root/build/sg13cmos5l_stdcell.v $root/build/mapped.v $PWD/tb.v"
