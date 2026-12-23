interface m (input [1:0] i, output o);
  assign o = i[0];
endinterface
module top(input a, input b, input [3:0] c, output o);
  m u({a, 1'b0}, o);
endmodule
