module dut #(parameter int N = 3) (input logic [15:0] x, output logic y);
  logic [3:0][N:0] d;
  assign d = x;
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
