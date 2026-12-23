module dut #(parameter int N = 3) (input logic clk, input logic [2:0] s, output logic [2:0] q);
  always_ff @(posedge clk)
    foreach (s[i]) q[i] <= s[i];
endmodule
