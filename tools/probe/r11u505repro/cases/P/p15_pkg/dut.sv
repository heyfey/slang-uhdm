`timescale 1ps/1fs
package pk;
  parameter A = 1s;
  parameter time B = 1s;
  localparam G = 3ns;
endpackage
module top;
  import pk::*;
  time r = A + B + G;
endmodule
