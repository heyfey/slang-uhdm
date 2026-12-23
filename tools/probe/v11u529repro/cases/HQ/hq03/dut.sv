module sub #(parameter int P [2] = '{0, 3}) (output int a, output int b);
  assign a = P[0];
  assign b = P[1];
endmodule
module top(output int a1, output int b1);
  sub o1(a1, b1);
  defparam o1.P = '{41, 42};
endmodule
