# Run from sim/.  make comp | run | verdi | clean
export PROJECT_ROOT := $(abspath ..)
UVM_HOME      ?= $(abspath ../../UVM)     # only used by the verilator target
UVM_VERBOSITY ?= UVM_MEDIUM
TEST          ?= apb_test
EXTRA         ?=                          # e.g. make run EXTRA="+UVM_PHASE_TRACE"

VCS_FLAGS = -full64 -sverilog -timescale=1ns/1ns -ntb_opts uvm \
            -debug_access+all -kdb -lca

comp:
	$(VCS_HOME)/bin/vcs $(VCS_FLAGS) -f ../project.f -top testbench -l comp.log

run:
	./simv +UVM_TESTNAME=$(TEST) +UVM_VERBOSITY=$(UVM_VERBOSITY) $(EXTRA) -l sim.log

all: comp run

verdi:
	$(VERDI_HOME)/bin/verdi -dbdir ./simv.daidir -ssf waves.vcd -nologo &

# Verilator (keeps working; UVM options live here instead of project.f)
verilator:
	verilator -Wno-fatal -Wno-WIDTHEXPAND -Wno-WIDTHTRUNC --assert --coverage --sv -j 4 \
	  +define+UVM_NO_DPI +incdir+$(UVM_HOME) $(UVM_HOME)/uvm_pkg_all_v2020_3_1_nodpi.svh \
	  -f ../project.f --top-module testbench --binary --trace
	./obj_dir/Vtestbench +UVM_TESTNAME=$(TEST) +UVM_VERBOSITY=$(UVM_VERBOSITY) $(EXTRA)

clean:
	rm -rf csrc simv simv.daidir ucli.key *.log *.vcd *.fsdb verdiLog obj_dir novas.* vc_hdrs.h