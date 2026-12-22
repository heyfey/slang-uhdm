module sub #(parameter R = 4'h0)(input a, output o);
  assign o = a ^ a ^ R[0];
endmodule
module top(input a, output o);
  sub uP(.a(a), .o(o));
endmodule
