module top #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  localparam int L = W * 2;
  logic [L-1:0] dd;
  assign dd = {a, a};
  always_comb begin z = 0; foreach (dd[k]) z ^= dd[k]; end
endmodule
