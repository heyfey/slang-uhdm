module dut #(parameter type T = logic [3:0]) (input T [3:0] d, input logic [3:0][1:0] e, output logic y);
  always_comb begin
    y = 1'b0;
    foreach (d[i]) foreach (e[j]) y = y ^ d[i][0] ^ e[j][0];
  end
endmodule
