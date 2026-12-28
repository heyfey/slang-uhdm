module top (input logic [7:0] a, output logic [7:0] y);
  localparam bit [3:0] W = 4;
  assign y = (W)'(a);
endmodule
