module top(output [63:0] o);
  parameter [7:0] PB = 8'd5;
  parameter PN = 7;
  parameter PH = 8'hA5;
  localparam [63:0] R1 = PB;
  localparam [63:0] R2 = PN;
  localparam [63:0] R3 = PH;
  initial $display("%d %d %d", R1, R2, R3);
  assign o = 0;
endmodule
