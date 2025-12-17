class add_monitor extends uvm_monitor;
   `uvm_component_utils(add_monitor)

   uvm_analysis_port#(add_item) item_send_port;
   virtual  add_if vif;
   add_item trans;

   function new(string name = "", uvm_component parent = null);
      super.new(name, parent);
      item_send_port = new("item_send_port", this);
    endfunction

    virtual function void build_phase (uvm_phase phase);
       super.build_phase(phase);
       
       if(!uvm_config_db#(virtual add_if)::get(this, "", "vif", vif))
	      `uvm_fatal("MON", "cannot acces inf") 
	endfunction

	virtual task run_phase(uvm_phase phase);
	   forever begin
	     @(posedge vif.clk);
             #1;
	     trans = add_item::type_id::create("trans", this);

	      trans.a = vif.a;
	      trans.b = vif.b;
	      trans.sum = vif.sum;

	      item_send_port.write(trans);
	end
	endtask
endclass

