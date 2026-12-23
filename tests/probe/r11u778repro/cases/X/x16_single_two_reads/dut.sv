module sub #(parameter R = 4'b0)(input a, output o);
  assign o = a ^ R[1] ^ R[0];
endmodule
module top(input a, output o);
  sub uP(.a(a), .o(o));
endmodule
