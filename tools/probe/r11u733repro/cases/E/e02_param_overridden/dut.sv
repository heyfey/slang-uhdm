module sub (output int q);
  typedef int t_t [4];
  parameter t_t P = '{1, 2, 3, 4};
  assign q = P[1];
endmodule
module dut (output int q0, q1);
  sub #(.P('{5, 6, 7, 8})) u0 (.q(q0));
  sub u1 (.q(q1));
endmodule
