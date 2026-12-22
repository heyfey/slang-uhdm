module sub #(parameter R = 4'b0)(input a, output o);
  assign o = R[0] ^ a;
endmodule
module top(input a, output o);
  sub uP(.a(a), .o(o));
endmodule
