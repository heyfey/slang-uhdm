interface bif #(parameter type T = logic, parameter type U = byte) ();
  T u;
  U v;
endinterface
module c (bif inp, output logic o);
  assign o = ^inp.u ^ ^inp.v;
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  c u (.inp(b), .o(o));
endmodule
