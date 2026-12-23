package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module top(input logic clk, input logic [3:0] a);
  always_ff @(posedge clk) assert (a != pk::SD);
endmodule
