package pk;
  typedef logic [127:0] k_t;
  parameter logic [127:0] K = 128'h14e8cecae3040d5e12286bb3cc113298;
endpackage
module m import pk::*; #(
  parameter logic [127:0] P = K
) (input logic clk, output logic [127:0] o, output logic [127:0] o2);
  assign o = P ^ 128'h1;
  always_ff @(posedge clk) o2 <= P;
endmodule
module top(input logic clk, output logic [127:0] o, output logic [127:0] o2);
  m u(.clk(clk), .o(o), .o2(o2));
endmodule
