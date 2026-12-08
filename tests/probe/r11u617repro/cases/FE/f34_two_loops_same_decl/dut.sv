module dut #(parameter int N = 3) (input logic clk, input logic [N-1:0] s, output logic o, output logic [N-1:0] q);
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
  always_ff @(posedge clk)
    foreach (s[j]) q[j] <= s[j];
endmodule
