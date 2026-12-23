module top #(parameter int W = 5) (input logic [2:0][W-1:0] a, output logic z);
  always_comb begin z = 0; foreach (a[, k]) z ^= a[0][k]; end
endmodule
