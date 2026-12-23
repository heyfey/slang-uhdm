// package parameters: wildcard size casts of several widths and digit placements
package pk;
  localparam int W = 8;
  localparam logic [7:0] P0 = (W)'('b1?_0x);
  localparam P1 = (W)'('b?1);
  localparam P2 = (4)'('b10xz11);
  localparam P3 = (16)'('hx);
  localparam P4 = (12)'('h?3);
  localparam P5 = (8)'(4'b1x);
  localparam P6 = (8)'(4'bz1);
endpackage
module top import pk::*; (input logic [7:0] a, output logic y);
  assign y = (a inside {P1, P2}) | (a[3:0] ==? P3[3:0]) | (a ==? P5) | (a ==? P6) | (a[3:0] ==? P4[3:0]);
endmodule
