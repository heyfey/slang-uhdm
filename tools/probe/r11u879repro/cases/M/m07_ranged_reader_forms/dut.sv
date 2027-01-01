module top(output [63:0] o);
  parameter PH = 8'hA5;
  parameter PBIN = 4'b1010;
  parameter [7:0] PB = 8'd5;
  parameter PS = 8'sd3;
  localparam [31:0] R1 = PH;
  localparam [3:0] R2 = PH;
  localparam [7:0] R3 = PBIN;
  localparam [1:0] R4 = PBIN;
  localparam [15:0] R5 = PB;
  localparam logic [63:0] R6 = PB;
  localparam bit [63:0] R7 = PH;
  localparam [63:0] R8 = PBIN;
  localparam [63:0] R9 = PS;
  localparam [63:0] R10 = (PH);
  assign o = R1 ^ R2 ^ R3 ^ R4 ^ R5 ^ R6 ^ R7 ^ R8 ^ R9 ^ R10;
endmodule
