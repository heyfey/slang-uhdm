module dut #(parameter int N = 3) (input logic clk, input logic [N-1:0] s, output logic [N-1:0] q);
  logic [N-1:0] x;
  assign x = s;
  always_ff @(posedge clk)
    foreach (x[i]) q[i] <= x[i];
endmodule
