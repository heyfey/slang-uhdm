module top #(parameter int N = 3) (input logic [2:0] b, output logic z);
  logic [N-1:-1] v;
  assign v = {b, 1'b0};
  always_comb begin z = 0; foreach (v[k]) z ^= v[k]; end
endmodule
