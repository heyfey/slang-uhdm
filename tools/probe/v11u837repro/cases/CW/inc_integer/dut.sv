module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  integer a = 3;
  always @(posedge clk) a++;
  assign o = a;
endmodule
