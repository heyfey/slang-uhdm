package pk;
  parameter logic [1:0] M = 2'd1;
endpackage
module c import pk::*; (input logic clk, input logic rst_ni, output logic [1:0] q [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    always_ff @(posedge clk or negedge rst_ni) begin
      if (!rst_ni) begin
        q[i] <= '0;
      end else begin
        q[i] <= M;
      end
    end
  end
endmodule
module top(input logic clk, input logic rst_ni, output logic [1:0] q [2]);
  c u(.clk, .rst_ni, .q);
endmodule
