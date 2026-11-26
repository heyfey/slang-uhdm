module m #(parameter int unsigned S = 3) (output int unsigned o0, o3);
  typedef int unsigned t_t [4];
  t_t P;
  assign P = '{(S + 0), (S + 1), (S + 2), (S + 3)};
  assign o0 = P[0];
  assign o3 = P[3];
endmodule
module dut (output int unsigned a0, a3, b0, b3);
  m #(.S(5)) u1 (.o0(a0), .o3(a3));
  m u2 (.o0(b0), .o3(b3));
endmodule
