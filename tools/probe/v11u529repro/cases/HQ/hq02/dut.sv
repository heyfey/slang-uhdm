module sub #(parameter int P [2] = '{0, 3}) (output int a, output int b);
  assign a = P[0];
  assign b = P[1];
endmodule
module top(output int a1, output int b1, output int a2, output int b2);
  localparam int L [2] = '{21, 22};
  sub #(.P(L)) o1(a1, b1);
  sub #('{31, 32}) o2(a2, b2);
endmodule
