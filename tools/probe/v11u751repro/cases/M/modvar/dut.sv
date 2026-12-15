`define MV(n) int n;
module top;
  int v1;
  `MV(v2)
  int v3;
endmodule
