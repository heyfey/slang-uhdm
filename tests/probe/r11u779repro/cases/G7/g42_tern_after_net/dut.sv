module sub #(parameter R = 4'b0, parameter Q = 4'b0)(input [1:0] a, output o);
  assign o = (a[0] & a[1]) & (1'b1 ? Q[0] : 1'b0);
endmodule
module top(input [1:0] a, output o);
  sub uP(.a(a), .o(o));
endmodule
