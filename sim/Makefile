LIB = work_adder

TB_DIR = ../tb
UVC_DIR = ../uvc
RTL_DIR = ../

INCDIRS = +incdir+$(UVC_DIR)/seq +incdir$(UVC_DIR)/env +incdir$(UVC_DIR)/tests

TESTS = add_test

all: compile regress summary

compile: 
	vlib $(LIB)
	vmap work $(LIB)
	vlog -work work $(TB_DIR)/add_if.sv $(RTL_DIR)/adder.v
	vlog -work work $(INCDIRS) $(UVC_DIR)/env/add_pkg.sv
	vlog -work work $(TB_DIR)/top.sv

regress:
	@mkdir -p logs
	@for t in $(TESTS); do \
	vsim -c top +UVM_TESTNAME=$$t -l logs/$$t.log -do "run -all;quit -f";  \
	done

summary:
	@echo""
	@echo"PASS"
	@grep -l "TEST PASSED" logs/.log | sed 's#.*/##'
	@echo ""
	@echo "FAIL"
	@grep -L "TEST PASSED" logs/.log | sed 's#.*/##'

clean:
	rm -rf $(LIB) transcript logs *.log modelsim.ini

.PHONY: all compile regress summary clean



