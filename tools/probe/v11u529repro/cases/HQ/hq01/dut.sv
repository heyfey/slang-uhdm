module sub #(parameter int P [2] = '{0, 3}) (output int a, output int b);
  assign a = P[0];
  assign b = P[1];
endmodule
module top(output int a1, output int b1, output int a2, output int b2);
  sub #(.P('{0: 5, 1: 6})) o1(a1, b1);
  sub #(.P('{default: 7})) o2(a2, b2);
endmodule
