typedef enum int { EA = 2, EB = 5 } e_t;
module dut #(parameter int N = 3) (input logic clk, input logic [EB-1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endmodule
