UVM_VERBOSITY = UVM_MEDIUM
SURFER ?= surfer
TEST = matmul_test
VERILATOR ?= verilator
WAVE_FILE = waves.vcd
TB_TOP = matmul_tb_top
UVM_HOME = ./../ADDV-labs/UVM
UVM_PKG ?= $(UVM_HOME)/uvm_pkg_all_v2020_3_1_nodpi.svh
all: sim clean

# This compiles RTL, runs the sim and dumps its results, and opens verdi with waves
run: compile_verdi sim waves_verdi

# This compiles with VCS and runs simulation
compile_and_sim:
	${VCS_HOME}/bin/vcs -R -full64 -sverilog -timescale=1ns/1ps -ntb_opts uvm-1.2 -f ../project.f -debug_access+all |& tee compile_and_sim.log

# This compiles with VCS
compile:
	${VCS_HOME}/bin/vcs -full64 -sverilog -timescale=1ns/1ps -ntb_opts uvm-1.2 -f ../project.f -debug_access+all |& tee compile.log

# This compiles with VCS and also generates the database for Verdi
compile_verdi:
	${VCS_HOME}/bin/vcs -full64 -sverilog -f ../project.f -debug_access+all -kdb -lca  |& tee compile_verdi.log

#This compiles UVM as well, but we are not using it for now
compile_uvm:
	${VCS_HOME}/bin/vcs -full64 -sverilog -f ../project.f -debug_access+all -ntb_opts uvm |& tee compile_uvm.log

# This runs simulation
sim:
	./simv

# This launches Verdi
verdi:
	$(VERDI_HOME)/bin/verdi -dbdir ./simv.daidir -nologo

# This launches Verdi with waves loaded
waves_verdi:
	$(VERDI_HOME)/bin/verdi -dbdir ./simv.daidir -ssf novas.fsdb -nologo

# Compile and run the testbench with Verilator's binary backend.
verilator:
	${VERILATOR} -Wno-fatal -Wno-WIDTHEXPAND -Wno-WIDTHTRUNC --assert --coverage --sv -j 4 --timescale 1ns/1ps +incdir+${UVM_HOME} +define+UVM_NO_DPI +incdir+. \
	${UVM_PKG} -f ../project.f --top-module ${TB_TOP} --binary --trace
	./obj_dir/V${TB_TOP} +UVM_TESTNAME=$(TEST) +UVM_VERBOSITY=$(UVM_VERBOSITY)

surfer:
	$(SURFER) $(WAVE_FILE)

clean:
	\rm -rf *.log *.h  csrc DVEFiles simv.daidir simv ucli.key vcdplus.vpd *.syn *.pvl *.mr *.svf command.log *.txt novas.conf  novas.rc  verdi_config_file  verdiLog novas.fsdb novas.log novas_dump.log

