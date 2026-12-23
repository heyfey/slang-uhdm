module dut (input logic [15:0] x, output logic [3:0][3:0] d, output logic y);
  assign d = x;
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
