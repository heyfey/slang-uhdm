module m (input [2:0] i, output o);
  assign o = i[0];
endmodule
module top(input a, input b, input [3:0] c, output o);
  m u({c[1:0], 1'b1}, o);
endmodule
