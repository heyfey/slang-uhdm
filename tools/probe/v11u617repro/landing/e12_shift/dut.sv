
module dut #(parameter int N = 2) (input logic clk, input logic [(1<<N)-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
