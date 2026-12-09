interface bif #(parameter type T = logic) ();
  T u;
  modport s (input u);
  modport m (output u);
endinterface
module c (bif.s inp, bif.m outp);
  assign outp.u = inp.u;
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) a ();
  bif #(.T(s_t)) b ();
  c u (.inp(a), .outp(b));
  assign a.u = '0;
  assign o = ^b.u;
endmodule
