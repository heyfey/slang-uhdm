typedef logic [1:0] T;
module dut (d, y);
  input T [3:0] d;
  output logic y;
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
