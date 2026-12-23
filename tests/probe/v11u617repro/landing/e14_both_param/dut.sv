
module dut #(parameter int N = 5, parameter int L = 2) (input logic clk, input logic [N:L] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
