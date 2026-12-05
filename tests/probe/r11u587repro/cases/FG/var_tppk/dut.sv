module dut #(parameter type T = logic [3:0]) (input logic [15:0] x, output logic y);
  T [3:0] d;
  assign d = x;
  always_comb begin
    y = 1'b0;
    foreach (d[i]) y = y ^ d[i][0];
  end
endmodule
