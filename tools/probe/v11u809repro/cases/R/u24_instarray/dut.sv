module m (input [1:0] i, output o);
  assign o = i[0];
endmodule
module top(input a, input b, input [3:0] c, output o);
  wire [1:0] oo;
  m u [1:0] ({a, 1'b0, a, b}, oo);
  assign o = oo[0];
endmodule
