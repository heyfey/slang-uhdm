package p; localparam int K = 2; endpackage
module top #(parameter int W = 8) (input logic [7:0] i, output logic [3:0][1:0][2:0] o, output logic [7:0] q);
  localparam int N = W / 4;
  logic [3:0][N-1:0][2:0] m;
  logic [15:0] v;
  for (genvar j = 0; j < 8; j++) begin : h
    assign m[j / p::K][j % p::K] = j;
  end
  assign o = m;
endmodule
