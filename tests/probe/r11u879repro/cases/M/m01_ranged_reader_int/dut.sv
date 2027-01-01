module top(output [63:0] o);
  parameter [7:0] PB = 8'd5;
  parameter PN = 7;
  parameter PH = 8'hA5;
  localparam [63:0] R1 = PB;
  localparam [63:0] R2 = PN;
  localparam [63:0] R3 = PH;
  localparam [31:0] R4 = PB;
  localparam [64:1] R5 = PH;
  assign o = R1 ^ R2 ^ R3 ^ R4 ^ R5;
endmodule
