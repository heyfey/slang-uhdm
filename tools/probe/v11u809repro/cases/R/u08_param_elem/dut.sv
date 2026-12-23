module m (input [1:0] i, output o);
  assign o = i[0];
endmodule
module top(input a, input b, input [3:0] c, output o);
  localparam P = 1'b1;
  m u({a, P}, o);
endmodule
