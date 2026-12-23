module ch (output int q);
  typedef int t_t [2][2];
  localparam t_t P = '{'{1, 2}, '{3, 4}};
  assign q = P[1][0];
endmodule
module dut (output int a, b, c);
  ch u0 (.q(a));
  ch u1 (.q(b));
  ch u2 (.q(c));
endmodule
