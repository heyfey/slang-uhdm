module top (input logic [7:0] a, output logic [7:0] y);
  localparam int W = 4;
  assign y = (W)'(a) + (W)'(a + 1);
endmodule
