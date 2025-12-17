class add_agent extends uvm_agent;
   `uvm_component_utils(add_agent)

   function new(string name = "", uvm_component parent = null);
      super.new(name, parent);
   endfunction

   add_driver driver;
   add_monitor monitor;
   add_golden golden;
   uvm_sequencer#(add_item) seqr;

   virtual function void build_phase(uvm_phase phase);
       super.build_phase(phase);
       driver = add_driver::type_id::create("driver", this);

       monitor = add_monitor::type_id::create("monitor", this);
       golden = add_golden::type_id::create("golden", this);
       seqr = uvm_sequencer#(add_item)::type_id::create("seqr", this);
   endfunction

   virtual function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
      driver.seq_item_port.connect(seqr.seq_item_export);
   endfunction

  endclass

