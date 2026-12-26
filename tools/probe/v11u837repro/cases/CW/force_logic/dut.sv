module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  logic [31:0] a = 3;
  initial force a = 5;
  assign o = a;
endmodule
