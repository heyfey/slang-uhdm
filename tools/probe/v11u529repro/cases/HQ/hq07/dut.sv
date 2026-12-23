typedef int pa_t [3];
module sub #(parameter pa_t P = '{1, 2, 3}) (output int a, output int c);
  assign a = P[0];
  assign c = P[2];
endmodule
module top(output int a1, output int c1);
  sub #(.P('{7, 8, 9})) o1(a1, c1);
endmodule
