module top (input logic [7:0] a, output logic [7:0] y);
  localparam int signed W = 4;
  assign y = (W)'(a);
endmodule
