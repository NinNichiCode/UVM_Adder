package add_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  `include "../seq/add_item.sv"

  `include "./add_driver.sv"
  `include "./add_monitor.sv"
  `include "./add_golden.sv"
  `include "./add_agent.sv"
  `include "./add_scoreboard.sv"
  `include "./add_env.sv"
  `include "../seq/add_seq.sv"
  `include "../tests/base_test.sv"
  `include "../tests/add_test.sv"

  endpackage
