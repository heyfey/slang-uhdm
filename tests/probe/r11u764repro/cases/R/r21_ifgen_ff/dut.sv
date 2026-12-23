package pk;
  parameter logic [1:0] M = 2'd1;
endpackage
module c import pk::*; (input logic clk, input logic rst_ni, output logic [1:0] q [2]);
  if (1) begin : g
    always_ff @(posedge clk) q[0] <= M;
  end
  assign q[1] = '0;
endmodule
module top(input logic clk, input logic rst_ni, output logic [1:0] q [2]);
  c u(.clk, .rst_ni, .q);
endmodule
