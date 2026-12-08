localparam int UW = 6;
module dut #(parameter int N = 3) (input logic clk, input logic [UW-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
