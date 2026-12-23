package p;
  typedef int unsigned t_t [4];
endpackage
module dut #(parameter int unsigned S = 3) (output int unsigned o0, o3);
  p::t_t P;
  assign P = '{(S + 0), (S + 1), (S + 2), (S + 3)};
  assign o0 = P[0];
  assign o3 = P[3];
endmodule
