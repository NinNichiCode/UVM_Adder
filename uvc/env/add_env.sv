class add_env extends uvm_env;
  `uvm_component_utils(add_env)

  function new (string name ="", uvm_component parent = null);
    super.new(name, parent);
  endfunction

  add_agent agent;
  add_scoreboard scoreboard;

  virtual function void build_phase (uvm_phase phase);
     super.build_phase(phase);
     agent = add_agent::type_id::create("agent", this);
     scoreboard = add_scoreboard::type_id::create("scoreboard", this);
  endfunction


  virtual function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
      agent.monitor.item_send_port.connect(scoreboard.item_got_imp.analysis_export);
      agent.golden.item_golden_port.connect(scoreboard.item_golden_imp.analysis_export);
   endfunction

endclass



