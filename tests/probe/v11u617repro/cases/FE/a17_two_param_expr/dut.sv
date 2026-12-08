module top #(parameter int A = 2, parameter int B = 3) (input logic [A+B-1:0] a, output logic z);
  always_comb begin z = 0; foreach (a[k]) z ^= a[k]; end
endmodule
