// a module localparam (not a package) and a typed package parameter of the same cast
package pk;
  localparam logic [7:0] T0 = 8'('b?1?1);
endpackage
module top(input logic [7:0] a, output logic y);
  localparam M0 = (8)'('b?1?1);
  assign y = (a ==? M0) | (a ==? pk::T0);
endmodule
