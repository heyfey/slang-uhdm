// § arrElemBoundReduceEnc826: a parenthesized bound `(W-1)` is the same
// fold, spanned at `W` inside the parentheses.
package r_pkg;
  parameter int unsigned W = 3;
  parameter logic [(W-1):0] SEL [2] = '{3'd5, 3'd6};
endpackage
module top import r_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
