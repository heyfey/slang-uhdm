module top #(parameter int W = 5) (input logic [$bits(int)-W:0] a, output logic z);
  always_comb begin z = 0; foreach (a[k]) z ^= a[k]; end
endmodule
