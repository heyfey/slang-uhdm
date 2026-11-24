module sub #(parameter int P [2][2] = '{'{0, 1}, '{2, 3}}) (output int a, output int b);
  assign a = P[0][1];
  assign b = P[1][0];
endmodule
module top(output int a1, output int b1);
  sub #(.P('{'{10, 11}, '{12, 13}})) o1(a1, b1);
endmodule
