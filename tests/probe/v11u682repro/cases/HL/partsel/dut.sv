module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  logic [3:0] x;
  assign x = i[$bits(4'h0)-1:0];
  assign o = {x, x};
endmodule
