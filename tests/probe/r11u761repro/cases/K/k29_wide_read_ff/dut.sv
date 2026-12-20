package pk;
  parameter int unsigned W = 128;
  parameter logic [W-1:0] K =
      128'h14e8cecae3040d5e12286bb3cc113298;
endpackage
module m import pk::*; #(
  parameter logic [W-1:0] P = K
) (input logic clk, output logic [W-1:0] o);
  always_ff @(posedge clk) o <= P;
endmodule
module top(input logic clk, output logic [127:0] o);
  m u(.clk(clk), .o(o));
endmodule
