module sub #(parameter R = 4'b0)(input a, output o);
  assign o = a ^ a ^ R[0];
endmodule
module top(input a, output o);
  sub #(.R(4'b1011)) uP(.a(a), .o(o));
endmodule
