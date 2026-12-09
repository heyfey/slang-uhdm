interface bif #(parameter type T = logic) ();
  T u;
  modport rd (input u);
endinterface
module leaf (bif.rd inp, output logic o);
  assign o = ^inp.u;
endmodule
module mid (bif.rd inp, output logic o);
  leaf l (.inp(inp), .o(o));
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  mid m (.inp(b), .o(o));
endmodule
