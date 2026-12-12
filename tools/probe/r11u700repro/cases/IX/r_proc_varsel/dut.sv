module top #(parameter int W = 8) (input logic [7:0] i, output logic [3:0][1:0][2:0] o, output logic [7:0] q);
  localparam int N = W / 4;
  logic [3:0][N-1:0][2:0] m;
  logic [15:0] v;
  assign m = i;
  for (genvar j = 0; j < 8; j++) begin : h
    always_comb v[j] = m[j / N][j % N][0];
  end
  assign q = v[7:0];
  assign o = m;
endmodule
