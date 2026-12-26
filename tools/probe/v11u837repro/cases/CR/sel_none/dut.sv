module top(input logic clk, input logic [31:0] t, output logic [31:0] o);
  int a = 3;
  assign o = {16'h0, a[15:0]};
endmodule
