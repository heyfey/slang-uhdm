// § xorReduceRecurses779
module sub #(parameter R = 4'b0)(input a, output o);
  assign o = (a ^ a) ^ R[0];
endmodule
module top(input a, output o, output o2);
  sub uP(.a(a), .o(o));
  sub #(.R(4'b0101)) uQ(.a(a), .o(o2));
endmodule
