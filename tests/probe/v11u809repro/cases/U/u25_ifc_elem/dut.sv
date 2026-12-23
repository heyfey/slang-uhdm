module m (input [4:0] i, output o);
  assign o = i[0];
endmodule
module top(input a, input b, input [3:0] c, output o);
  m u({a, c}, o);
endmodule
