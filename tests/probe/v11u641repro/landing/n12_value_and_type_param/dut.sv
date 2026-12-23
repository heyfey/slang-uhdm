interface bif #(parameter int W = 2, parameter type T = logic) ();
  logic [W-1:0] w;
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = ^inp.u ^ ^inp.w;
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.W(4), .T(s_t)) b ();
  c u (.inp(b), .o(o));
endmodule
