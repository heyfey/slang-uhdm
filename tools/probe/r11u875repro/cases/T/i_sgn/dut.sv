module top(input [10:0] v, input w, output o);
  parameter signed [3:0] P = 5;
  assign o = v[P];
endmodule
