module sub #(parameter P = 1)(output o, input i);
  assign o = i;
endmodule
module top(input a, output b);
  sub #(5) u (b, a);
endmodule
