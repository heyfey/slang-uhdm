module dut (input logic [3:0][3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i, j]) y = y ^ d[i][j];
  end
endmodule
