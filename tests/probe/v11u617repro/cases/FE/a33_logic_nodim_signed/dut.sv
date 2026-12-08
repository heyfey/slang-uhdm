module top #(parameter int W = 5) (input logic signed [W:1] a, output logic z);
  always_comb begin z = 0; foreach (a[k]) z ^= a[k]; end
endmodule
