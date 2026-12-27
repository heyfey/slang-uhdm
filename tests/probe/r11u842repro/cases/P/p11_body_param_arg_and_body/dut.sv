`define PD(n) localparam n = 1; localparam I = 3;

module t (output [1:0] w);
  localparam J = 2;
  `PD(X)
  localparam K = 4;
  assign w = X + I + J + K;
endmodule
