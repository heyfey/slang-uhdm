module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  parameter int Q = $bits(4'b0) + 1;
  assign o = Q;
endmodule
