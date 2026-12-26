module top(input logic clk, input logic [3:0] x, output logic [31:0] o);
  integer a = 3;
  always_ff @(posedge clk) a <= a + 1;
  assign o = a;
endmodule
