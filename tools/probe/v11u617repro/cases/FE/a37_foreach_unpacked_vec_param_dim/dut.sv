module top #(parameter int W = 5, parameter int D = 3) (input logic [W-1:0] a, output logic z);
  logic [W-1:0] m [D];
  always_comb for (int j = 0; j < D; j++) m[j] = a;
  always_comb begin z = 0; foreach (m[j]) foreach (m[j][k]) z ^= m[j][k]; end
endmodule
