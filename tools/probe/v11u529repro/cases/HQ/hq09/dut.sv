module sub #(parameter int P [3] = '{0, 3, 4}) (output int a, output int c);
  assign a = P[0];
  assign c = P[2];
endmodule
module top(output int a1, output int c1);
  sub #(.P('{3{5}})) o1(a1, c1);
endmodule
