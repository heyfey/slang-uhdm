module top(o);
  output o;
  wire signed [7:0] w [3:0];
  assign o = w[0][1];
endmodule
