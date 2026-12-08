module top #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  logic [W-1:0] mem [3];
  always_comb begin mem[0] = a; mem[1] = a; mem[2] = a; end
  always_comb begin z = 0; foreach (mem[j, k]) z ^= mem[j][k]; end
endmodule
