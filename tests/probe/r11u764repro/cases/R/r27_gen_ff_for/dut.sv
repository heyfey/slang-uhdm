package pk;
  parameter logic [1:0] M = 2'd1;
endpackage
module c import pk::*; (input logic clk, input logic rst_ni, output logic [1:0] q [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      q[i] = '0;
      for (int k = 0; k < 1; k++) q[i] = M;
    end
  end
endmodule
module top(input logic clk, input logic rst_ni, output logic [1:0] q [2]);
  c u(.clk, .rst_ni, .q);
endmodule
