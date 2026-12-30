#!/bin/sh
# Build a Verilator binary of a testbench against the DES option RTL (Windows MSYS2 recipe of this machine).
# Usage: vbuild.sh <obj dir> <top module> <extra verilator args...>   (run from any folder)
OBJ="$1"; TOP="$2"; shift 2
ROOT=.
export VERILATOR_ROOT=tools/oss-cad-suite/share/verilator
export PATH="tools/msys64/ucrt64/bin:tools/msys64/usr/bin:/c/Tools/oss-cad-suite/bin:/c/Tools/oss-cad-suite/lib:$PATH"
SH=tools/msys64/usr/bin/sh.exe
export SHELL=$SH MAKESHELL=$SH CONFIG_SHELL=$SH
PY=python
cd $ROOT/rtl/ht_aes_gcm_acc_des || exit 1
verilator_bin.exe --binary --timing -Wno-fatal -Wno-lint -Wno-style --top-module "$TOP" --Mdir "$OBJ" \
  -MAKEFLAGS "-j4 OPT_FAST=-O1 OPT_GLOBAL=-O1 PYTHON3=$PY SHELL=$SH" -CFLAGS -D_GLIBCXX_USE_CXX11_ABI=0 \
  -f filelist.f "$@"
