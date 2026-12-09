interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut (output logic [1:0] o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif b0 ();
  bif #(.T(s_t)) b1 ();
  assign o[0] = b0.u;
  assign o[1] = b1.u.a;
endmodule
