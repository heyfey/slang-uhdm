module top #(parameter int W = 5) (input logic clk, input logic [W-1:0] a, output logic z, output logic [W-1:0] q);
  always_comb begin z = 0; foreach (a[k]) z ^= a[k]; end
  always_ff @(posedge clk) foreach (a[k]) q[k] <= a[k];
endmodule
