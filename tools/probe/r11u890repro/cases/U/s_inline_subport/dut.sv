module t(input [3:0] a, output o);
  s u(.x(a), .o(o));
endmodule
module s(input logic signed [3:0] x, output o);
  assign o = x[0];
endmodule
