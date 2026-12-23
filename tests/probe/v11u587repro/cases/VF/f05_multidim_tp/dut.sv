module dut #(parameter type T = logic [3:0]) (input T [3:0][1:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i,j]) y = y ^ d[i][j][0];
  end
endmodule
