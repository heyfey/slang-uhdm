module sub #(parameter R = 4'b0)(input a, output o);
  assign o = a ^ R[0];
endmodule
module top(input a, output o);
  sub #(.R(4'b10x1)) uR(.a(a), .o(o));
endmodule
