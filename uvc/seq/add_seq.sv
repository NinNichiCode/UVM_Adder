class add_seq extends uvm_sequence#(add_item);
   `uvm_object_utils(add_seq)

   function new(string name = "");
      super.new(name);
   endfunction

   add_item req;
   virtual task body();
      req = add_item::type_id::create("req");
      
      repeat(10) begin
      `uvm_do(req)
`uvm_info(get_type_name(), $sformatf("add_seq: finished one req at time %0t", $time), UVM_LOW)
      end

   endtask

 endclass


   
