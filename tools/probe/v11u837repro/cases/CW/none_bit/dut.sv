module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  bit [31:0] a = 3;
  assign o = a;
endmodule
