module top #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  wire logic [W-1:0] nw;
  assign nw = a;
  always_comb begin z = 0; foreach (nw[k]) z ^= nw[k]; end
endmodule
