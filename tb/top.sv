
`timescale 1ns/1ps

`include "uvm_macros.svh"
import uvm_pkg::*;
import add_pkg::*;

module top();

  logic clk;

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  add_if vif(clk);

  adder dut (.a(vif.a), .b(vif.b), .sum(vif.sum));

  initial begin 
    uvm_config_db#(virtual add_if)::set(null, "*", "vif", vif);
    run_test();
  end

endmodule
