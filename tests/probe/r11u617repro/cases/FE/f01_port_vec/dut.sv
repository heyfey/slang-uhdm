module dut #(parameter int N = 3) (input logic clk, input logic [N-1:0] s, output logic [N-1:0] q);
  always_ff @(posedge clk)
    foreach (s[i]) q[i] <= s[i];
endmodule
