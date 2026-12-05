module dut (input logic a, output logic y);
  logic [3:0] d [2];
  always_comb begin
    y = 1'b0;
    foreach (d[i,j]) y = y ^ d[i][j];
  end
endmodule
