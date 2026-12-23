module sub #(parameter P = 1'b0, parameter R = 4'b0)(input a, output o);
  assign o = a ^ R[0] ^ P[0];
endmodule
module top(input a, output o);
  sub uP(.a(a), .o(o));
endmodule
