module top(input [10:0] v, output o);
  parameter [3:0] P = 'h8;
  assign o = v[P];
endmodule
