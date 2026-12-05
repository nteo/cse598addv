# Run from sim/.  `make run` compiles, simulates, then opens Verdi.
export PROJECT_ROOT := $(abspath ..)
UVM_HOME      ?= $(abspath ../../UVM)     # only used by the verilator target
UVM_VERBOSITY ?= UVM_MEDIUM
TEST          ?= apb_test
EXTRA         ?=                          # e.g. make run EXTRA="+UVM_PHASE_TRACE"

VERDI_PLI_DIR ?= $(VERDI_HOME)/share/PLI/VCS/linux64
VCS_FLAGS = -full64 -sverilog -timescale=1ns/1ns -ntb_opts uvm +define+VCS \
            -debug_access+all -kdb -lca \
            -P $(VERDI_PLI_DIR)/novas.tab $(VERDI_PLI_DIR)/pli.a

.PHONY: comp sim run all verdi clean verilator

comp:
	$(VCS_HOME)/bin/vcs $(VCS_FLAGS) -f ../project.f -top testbench -l comp.log

sim:
	./simv +UVM_TESTNAME=$(TEST) +UVM_VERBOSITY=$(UVM_VERBOSITY) $(EXTRA) -l sim.log

run: comp sim verdi

all: run

verdi:
	$(VERDI_HOME)/bin/verdi -dbdir ./simv.daidir -ssf novas.fsdb -nologo &

# Verilator (keeps working; UVM options live here instead of project.f)
verilator:
	verilator -Wno-fatal -Wno-WIDTHEXPAND -Wno-WIDTHTRUNC --assert --coverage --sv -j 4 \
	  +define+UVM_NO_DPI +incdir+$(UVM_HOME) $(UVM_HOME)/uvm_pkg_all_v2020_3_1_nodpi.svh \
	  -f ../project.f --top-module testbench --binary --trace
	./obj_dir/Vtestbench +UVM_TESTNAME=$(TEST) +UVM_VERBOSITY=$(UVM_VERBOSITY) $(EXTRA)

clean:
	rm -rf csrc simv simv.daidir ucli.key *.log *.vcd *.fsdb verdiLog obj_dir novas.* vc_hdrs.h