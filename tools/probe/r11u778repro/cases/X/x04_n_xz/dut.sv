module sub #(parameter N = 8)(input a, output o);
  assign o = a ^ N[0];
endmodule
module top(input a, output o);
  sub #(.N(4'b10x1)) uN(.a(a), .o(o));
endmodule
