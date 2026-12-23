interface dut #(parameter int W = 4, parameter type d_t = logic [W-1:0]) ();
  struct packed { d_t a; logic b; } v;
  modport mp(input v);
endinterface
