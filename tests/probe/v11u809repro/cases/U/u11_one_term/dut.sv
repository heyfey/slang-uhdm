module m (input [1:0] i);
endmodule
module top(input a, input b, input [3:0] c, output o);
  m u({a, 1'b0});
endmodule
