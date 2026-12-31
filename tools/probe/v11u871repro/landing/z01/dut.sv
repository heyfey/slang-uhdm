// landing 871 z01: unbased decimal defaults with leading zeros at several declared kinds
module top ();
  parameter P0 = 00;
  parameter integer P1 = 007;
  parameter int P2 = 010;
  parameter [7:0] P3 = 012;
  localparam L0 = 0009;
  wire [7:0] w = P3 + L0;
endmodule
