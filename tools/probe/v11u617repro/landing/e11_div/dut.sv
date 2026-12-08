
module dut #(parameter int N = 4) (input logic clk, input logic [N/2:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
