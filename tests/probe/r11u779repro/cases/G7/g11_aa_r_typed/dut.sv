module sub #(parameter logic [3:0] R = 4'b0)(input a, output o);
  assign o = a ^ a ^ R[0];
endmodule
module top(input a, output o);
  sub uP(.a(a), .o(o));
endmodule
