module dut (input wire logic [3:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i];
  end
endmodule
