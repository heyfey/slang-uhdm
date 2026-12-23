module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  logic [$bits(4'h3)-1:0] x;
  assign x = i[3:0];
  assign o = {x, x};
endmodule
