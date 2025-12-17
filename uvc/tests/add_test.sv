class add_test extends base_test;
   `uvm_component_utils(add_test)

   function new (string name = "", uvm_component parent = null);
      super.new(name, parent);
   endfunction

   virtual task run_test_seq();
      add_seq seq;
      seq = add_seq::type_id::create("seq");
      seq.start(env.agent.seqr);
   endtask

 endclass
