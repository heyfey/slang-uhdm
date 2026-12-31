module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  assign o = v[P + 1] & 1'b1;
endmodule
