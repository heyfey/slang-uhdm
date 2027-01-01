module top(output [31:0] o);
  parameter real P = 2.0;
  parameter integer PI = 3;
  parameter [7:0] PB = 8'd5;
  parameter PN = 7;
  parameter [4:0] PH = 5'h1f;
  localparam [4:0] R1 = PN;
  localparam integer R2 = PI;
  localparam R3 = PN;
  localparam [7:0] R4 = PB;
  localparam [0:0] R5 = PH;
  localparam [4:0] R6 = PH;
  localparam R7 = PB;
  localparam integer R8 = P;
  assign o = R1 + R2 + R3 + R4 + R5 + R6 + R7 + R8;
endmodule
