class add_item extends uvm_sequence_item;

   rand bit a;
   rand bit b;
   bit sum;

   function new(string name = "add_item");
      super.new(name);
    endfunction

   `uvm_object_utils_begin(add_item)
      `uvm_field_int(a, UVM_DEFAULT)
      `uvm_field_int(b, UVM_DEFAULT)
      `uvm_field_int(sum, UVM_DEFAULT)
   `uvm_object_utils_end
endclass
