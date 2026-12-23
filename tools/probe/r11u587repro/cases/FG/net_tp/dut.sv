module dut #(parameter type T = logic [3:0]) (input logic [15:0] x, output logic y);
  wire T d = x;
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i];
  end
endmodule
