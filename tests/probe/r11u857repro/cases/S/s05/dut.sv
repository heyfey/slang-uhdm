module top(i, o);
  input [7:0] i;
  output o;
  wire signed [7:0] i;
  assign o = i[0];
endmodule
