typedef logic [3:0] T0;
typedef T0 [1:0] T;
module dut (input wire T [1:0] d, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0][0];
  end
endmodule
