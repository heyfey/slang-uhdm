module sub (output int q);
  typedef int t_t [3];
  localparam t_t P = '{5, 6, 7};
  assign q = P[2];
endmodule
module dut (output int q0, q1, q2);
  sub u0 (.q(q0));
  sub u1 (.q(q1));
  sub u2 (.q(q2));
endmodule
