class add_golden extends uvm_monitor;
   `uvm_component_utils(add_golden)

   uvm_analysis_port#(add_item) item_golden_port;
   virtual  add_if vif;
   add_item trans;

   function new(string name = "", uvm_component parent = null);
      super.new(name, parent);
      item_golden_port = new("item_golden_port", this);
    endfunction

    virtual function void build_phase (uvm_phase phase);
       super.build_phase(phase);
       
       if(!uvm_config_db#(virtual add_if)::get(this, "", "vif", vif))
	      `uvm_fatal("GOLDEN", "cannot acces inf") 
	endfunction


      function void predict();
          trans.sum = trans.a + trans.b;
      endfunction

	virtual task run_phase(uvm_phase phase);
	   forever begin 
              @(posedge vif.clk);
               #1;
             trans = add_item::type_id::create("trans", this);

	      trans.a = vif.a;
	      trans.b = vif.b;
	               
	     predict();

	      item_golden_port.write(trans);
	end
	endtask
endclass

