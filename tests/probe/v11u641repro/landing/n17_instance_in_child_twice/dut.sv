interface bif #(parameter type T = logic) ();
  T u;
endinterface
module mid (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  assign o = b.u.a;
endmodule
module dut (output logic [1:0] o);
  mid m0 (.o(o[0]));
  mid m1 (.o(o[1]));
endmodule
