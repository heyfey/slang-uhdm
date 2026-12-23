
module dut #(parameter integer N = 3) (input logic clk, input logic [N-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
