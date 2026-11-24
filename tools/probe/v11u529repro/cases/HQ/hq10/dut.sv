module sub #(parameter int P [1:0] = '{0, 3}, parameter int Q [0:1] = '{5, 6}) (output int a, output int b);
  assign a = P[0] + Q[0];
  assign b = P[1] + Q[1];
endmodule
module top(output int a1, output int b1);
  sub #(.P('{100, 200}), .Q('{1, 2})) o1(a1, b1);
endmodule
