module top #(parameter int W = 5) (inout wire logic [W-1:0] io, output logic z);
  always_comb begin z = 0; foreach (io[k]) z ^= io[k]; end
endmodule
