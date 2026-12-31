module top(input [10:0] v, output o);
  parameter [3:0] P = 4'd8;
  assign o = v[P];
endmodule
