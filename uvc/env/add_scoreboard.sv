class add_scoreboard extends uvm_scoreboard;
   `uvm_component_utils(add_scoreboard)

   function new(string name = "", uvm_component parent = null);
      super.new(name, parent);
   endfunction

   add_item tr, tr_golden;

   uvm_tlm_analysis_fifo#(add_item) item_got_imp;
   uvm_tlm_analysis_fifo#(add_item) item_golden_imp;

   virtual function void build_phase (uvm_phase phase);
       super.build_phase(phase);
       item_got_imp = new("item_got_imp", this);
       item_golden_imp = new("item_golden_imp", this);
       tr = add_item::type_id::create("tr", this);
       tr_golden = add_item::type_id::create("tr_golden", this);
    endfunction

    virtual task run_phase(uvm_phase phase);
       forever begin 
           item_got_imp.get(tr);
	   item_golden_imp.get(tr_golden);

	   if(tr.compare(tr_golden)) 
		   `uvm_info("SB" , $sformatf(" PASSED, a = %0h, b =%0h, sum = %0h <> a_gol = %0h, b_gol = %0h, sum_gol = %0h", tr.a, tr.b, tr.sum, tr_golden.a, tr_golden.b, tr_golden.sum), UVM_LOW)
            else 

		   `uvm_error("SB" , $sformatf(" FAILED, a = %0h, b =%0h <> a_gol = %0h, b_gol = %0h", tr.a, tr.b, tr_golden.a, tr_golden.b))

         end
endtask

endclass
