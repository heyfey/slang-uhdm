module top(input logic [3:0] x, output logic [31:0] o, output logic [3:0] w);
  parameter P = 4'b1011;
  parameter real RP = 21.37;
  logic [7:0] arr [3:0];
  assign o = $countbits(4'b1011, 1'b1);
  assign w = x;
endmodule
