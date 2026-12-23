module top #(parameter int W = 5) (input logic [1:0][2:0][W-1:0] a, output logic z);
  always_comb begin z = 0; foreach (a[i, j, k]) z ^= a[i][j][k]; end
endmodule
