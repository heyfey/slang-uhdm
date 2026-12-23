module m (input [1:0] i, output o);
  assign o = i[0];
endmodule
module top(input a, input b, input [3:0] c, output o);
  if (1) begin : g
    m u({a, 1'b0}, o);
  end
endmodule
