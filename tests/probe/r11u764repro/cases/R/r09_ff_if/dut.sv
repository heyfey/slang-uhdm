package pk;
  parameter logic [1:0] M = 2'd1;
endpackage
module c import pk::*; (input logic clk, input logic rst_ni, output logic [1:0] q [2]);
  always_ff @(posedge clk or negedge rst_ni) begin
    if (!rst_ni) q[0] <= '0;
    else q[0] <= M;
  end
  assign q[1] = '0;
endmodule
module top(input logic clk, input logic rst_ni, output logic [1:0] q [2]);
  c u(.clk, .rst_ni, .q);
endmodule
