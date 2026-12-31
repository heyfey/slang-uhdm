module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  logic [3:0] r = P;
  assign o = r[0];
endmodule
