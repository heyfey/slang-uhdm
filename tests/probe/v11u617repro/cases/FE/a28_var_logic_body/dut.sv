module top #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  var logic [W-1:0] v2;
  assign v2 = a;
  always_comb begin z = 0; foreach (v2[k]) z ^= v2[k]; end
endmodule
