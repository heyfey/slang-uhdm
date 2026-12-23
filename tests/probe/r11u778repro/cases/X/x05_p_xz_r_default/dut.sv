module sub #(parameter P = 1'b0, parameter R = 4'b0)(input a, output o);
  assign o = a ^ P[0] ^ R[0];
endmodule
module top(input a, output o);
  sub #(.P(4'b10x1)) uP(.a(a), .o(o));
endmodule
