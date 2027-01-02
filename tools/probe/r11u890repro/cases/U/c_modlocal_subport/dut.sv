module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s #(parameter type T = logic [3:0]) (input T x, output o);
  assign o = x[0];
endmodule
