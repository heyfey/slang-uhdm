typedef logic [7:0] T;
module dut(input T [3:0][1:0] d, output logic [7:0] y);
  always_comb begin
    y = '0;
    foreach (d[i, j]) y ^= d[i][j];
  end
endmodule
