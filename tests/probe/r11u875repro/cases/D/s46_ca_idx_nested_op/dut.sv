module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  assign o = v[(P & 4'h3) ^ 4'h1];
endmodule
