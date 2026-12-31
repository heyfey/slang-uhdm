module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  wire [3:0] n = P;
  assign o = n[0];
endmodule
