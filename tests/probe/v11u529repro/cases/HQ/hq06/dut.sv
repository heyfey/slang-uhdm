module sub #(parameter int P [2] = '{0, 3}) (output int a, output int b);
  assign a = P[0];
  assign b = P[1];
endmodule
module top(output int a1, output int b1, output int a2, output int b2, output int a3, output int b3);
  sub #(.P('{1, 2})) o1(a1, b1);
  sub #(.P('{3, 4})) o2(a2, b2);
  sub o3(a3, b3);
endmodule
