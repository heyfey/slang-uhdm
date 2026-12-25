// § arrElemBoundReduceEnc826: `W-1` of a package array parameter's element
// is golden INT:2 at the span of `W` in the importer's listings.
package r_pkg;
  parameter int unsigned W = 3;
  parameter logic [W-1:0] SEL [2] = '{3'd5, 3'd6};
endpackage
module top import r_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
