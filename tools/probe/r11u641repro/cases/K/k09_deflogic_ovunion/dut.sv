interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut (output logic o);
  typedef union packed { logic [6:0] a; logic [6:0] b; } s_t;
  bif #(.T(s_t)) b ();
  assign o = b.u.a[0];
endmodule
