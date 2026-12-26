module top(input logic clk, input logic [3:0] x, output logic [31:0] o);
  event e;
  integer a = 3;
  always @(e) a = a + 1;
  assign o = a;
endmodule
