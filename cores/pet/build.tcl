# SPDX-License-Identifier: GPL-3.0-or-later
# The flat build of this core: mono/build_mono.tcl with the build variant below. tools/build_core.sh runs it in build/pet/stage/host, with TRX_BUILD
# (the output folder) and TRX_STOP set; every file it reads comes from the stage (stage.toml, this folder).
foreach v {TRX_FEATURES TRX_DEFS} { if {[info exists ::env($v)]} { unset ::env($v) } }
set ::env(TRX_FEATURES) {jtag}
source ../cores/pet/mono/build_mono.tcl
if {[file exists $::env(TRX_BUILD)/pet_mono.bit]} { file rename -force $::env(TRX_BUILD)/pet_mono.bit $::env(TRX_BUILD)/pet.bit }
