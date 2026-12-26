module top(input logic clk, input logic [7:0] t, output logic [7:0] o);
  byte a = 3;
  initial a = 5;
  assign o = a;
endmodule
