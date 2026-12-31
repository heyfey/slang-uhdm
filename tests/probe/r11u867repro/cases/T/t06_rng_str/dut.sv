module top(input [10:0] v, output o);
  parameter [15:0] P = "ab";
  assign o = v[0];
endmodule
