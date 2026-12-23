module m (input [1:0] i, input j, output o);
  assign o = i[0] ^ j;
endmodule
module top(input a, input b, input [3:0] c, output o);
  m u({a, b}, b, o);
endmodule
