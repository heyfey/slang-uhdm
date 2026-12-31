module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  localparam [3:0] Q = P;
  assign o = v[0];
endmodule
