module sub #(parameter P = 1, Q = 2)(output o, input i);
  assign o = i;
endmodule
module top(input a, output b);
  sub #(5, 3) u (b, a);
endmodule
