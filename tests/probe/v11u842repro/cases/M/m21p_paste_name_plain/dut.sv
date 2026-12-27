`define LD(n) localparam int n``_W = 1; localparam int I = 2;
module top(output logic [7:0] o);
  localparam int J0 = 0;
  localparam int X_W = 1; localparam int I = 2;
  localparam int J = 3;
  assign o = 8'(J0 + X_W + I + J);
endmodule
