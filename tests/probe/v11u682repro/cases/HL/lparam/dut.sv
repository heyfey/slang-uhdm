module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  localparam int P = $bits(8'h1);
  assign o = P;
endmodule
