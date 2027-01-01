// landing 879 z01: operations over parameters and literals in continuous assignments, ranges and initialisers
module dut (input [7:0] a, output [7:0] y, output [15:0] z, output w);
  parameter P = 3;
  parameter [3:0] Q = 4'd5;
  localparam L = P + Q;
  localparam M = (P > 2) ? Q << 1 : Q;
  wire [P+Q-1:0] t;
  wire [L*2-1:0] u = {L{1'b1}};
  reg [7:0] r = P * 2 + 1;
  assign y = a + (P - 1);
  assign z = {Q, 4'b0, 8'd2 ** P};
  assign w = (P == 3) && (Q != 0);
  assign t = a ^ {8{P[0]}};
endmodule
