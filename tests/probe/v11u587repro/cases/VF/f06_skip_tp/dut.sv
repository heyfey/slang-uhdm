module dut #(parameter type T = logic [3:0]) (input T [3:0][1:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i,,k]) y = y ^ d[i][0][k];
  end
endmodule
