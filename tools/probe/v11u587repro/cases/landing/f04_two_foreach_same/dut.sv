typedef logic [7:0] T;
module dut(input T [3:0] d, output logic [7:0] y);
  always_comb begin
    y = '0;
    foreach (d[i]) y ^= d[i];
    foreach (d[j]) y |= d[j];
  end
endmodule
