interface bif #(parameter type T = logic) ();
  T u;
endinterface
module c (bif p, bif q, output logic o);
  assign o = ^p.u ^ ^q.u;
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b0 ();
  bif #(.T(int)) b1 ();
  c u (.p(b0), .q(b1), .o(o));
endmodule
