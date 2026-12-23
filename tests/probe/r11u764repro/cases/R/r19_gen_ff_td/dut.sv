package pk;
  typedef logic [1:0] m_t;
  parameter m_t M = 2'd1;
endpackage
module c import pk::*; (input logic clk, input logic rst_ni, output logic [1:0] q [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    always_ff @(posedge clk) q[i] <= M;
  end
endmodule
module top(input logic clk, input logic rst_ni, output logic [1:0] q [2]);
  c u(.clk, .rst_ni, .q);
endmodule
