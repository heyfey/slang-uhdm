typedef logic [3:0] T;
module dut (input logic [15:0] x, output logic y);
  T d;
  assign d = x;
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i];
  end
endmodule
