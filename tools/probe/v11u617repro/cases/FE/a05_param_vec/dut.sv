module top #(parameter int W = 5, parameter logic [W-1:0] P = '1) (output logic z);
  always_comb begin z = 0; foreach (P[k]) z ^= P[k]; end
endmodule
