package pk;
  parameter logic [1:0] M = 2'd1;
endpackage
interface ifc import pk::*; (input logic clk);
  logic [1:0] q [2];
  for (genvar i = 0; i < 2; i++) begin : g
    always_ff @(posedge clk) q[i] <= M;
  end
endinterface
module top(input logic clk, output logic [1:0] o);
  ifc u(.clk);
  assign o = u.q[0];
endmodule
