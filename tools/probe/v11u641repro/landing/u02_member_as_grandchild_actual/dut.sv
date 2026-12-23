interface bif #(parameter type T = logic) ();
  T u;
endinterface
module leaf (input logic [6:0] d, output logic o);
  assign o = ^d;
endmodule
module c (bif inp, output logic o);
  leaf l (.d(inp.u), .o(o));
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  c u (.inp(b), .o(o));
endmodule
