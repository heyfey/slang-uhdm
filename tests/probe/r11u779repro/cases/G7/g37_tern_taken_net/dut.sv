module sub #(parameter R = 4'b0, parameter Q = 4'b0)(input [1:0] a, output o);
  assign o = (1'b1 ? a[0] : 1'b0) & Q[0];
endmodule
module top(input [1:0] a, output o);
  sub uP(.a(a), .o(o));
endmodule
