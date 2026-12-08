module top #(parameter int W = 5) (input logic [W-1:0] a, input logic [W+1:0] b, output logic z);
  always_comb begin z = 0; foreach (a[k]) foreach (b[m]) z ^= a[k] & b[m]; end
endmodule
