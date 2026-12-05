module dut #(parameter type T = logic [3:0]) (input logic clk, input T [3:0] d, output logic y);
  always_latch begin
    if (clk) begin y = 1'b0; foreach (d[i]) y = y ^ d[i][0]; end
  end
endmodule
