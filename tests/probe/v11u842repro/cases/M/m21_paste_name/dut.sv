`define LD(n) localparam int n``_W = 1; localparam int I = 2;
module top(output logic [7:0] o);
  localparam int J0 = 0;
  `LD(X)
  localparam int J = 3;
  assign o = 8'(J0 + X_W + I + J);
endmodule
