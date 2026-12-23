// wider than 64 bits, signed literal, octal and decimal (abstain)
package pk;
  localparam P0 = (80)'('b1x);
  localparam P1 = (8)'('sb1?);
  localparam P2 = (8)'('o7x);
  localparam P3 = (8)'('dx);
  localparam P4 = (70)'('hx_0000_0000_0000_0001);
endpackage
module top import pk::*; (input logic [7:0] a, output logic y);
  assign y = (a ==? P1) | (a ==? P2) | (a ==? P3) | (a ==? P0[7:0]) | (a ==? P4[7:0]);
endmodule
