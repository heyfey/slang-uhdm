module top(input logic clk, input logic [3:0] x, output logic [31:0] o);
  int a = $rtoi(2.5);
  assign o = a;
endmodule
