module top #(parameter int W = 5) (output logic z);
  logic [W-1:0] p1 = '0, p2 = '1;
  always_comb begin z = 0; foreach (p2[k]) z ^= p2[k]; foreach (p1[k]) z ^= p1[k]; end
endmodule
