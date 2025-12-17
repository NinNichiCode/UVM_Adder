class add_driver extends uvm_driver#(add_item);
  `uvm_component_utils(add_driver)

  function new(string name = "", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  virtual add_if vif;
  add_item trans;

  virtual function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      
      if(!uvm_config_db#(virtual add_if)::get(this, "", "vif", vif))
         `uvm_fatal("DRV", "cannot access Interface");
   endfunction

   virtual task run_phase(uvm_phase phase);
       forever begin 
          
	  @(posedge vif.clk);
            seq_item_port.get_next_item(trans);
	    vif.a <= trans.a;
	    vif.b <= trans.b;
	    seq_item_port.item_done();
       end
   endtask
 endclass
