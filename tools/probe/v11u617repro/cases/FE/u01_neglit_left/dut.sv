module top #(parameter int N = 3) (input logic [-1:-N] a, output logic z);
  always_comb begin z = 0; foreach (a[k]) z ^= a[k]; end
endmodule
