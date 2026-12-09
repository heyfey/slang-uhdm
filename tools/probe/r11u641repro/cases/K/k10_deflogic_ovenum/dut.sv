interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut (output logic o);
  typedef enum logic [1:0] { A, B } s_t;
  bif #(.T(s_t)) b ();
  assign o = b.u[0];
endmodule
