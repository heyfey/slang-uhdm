// § arrElemBoundReduceEnc826: `2*W-4` is INT at the span of `2*W`.
package r_pkg;
  parameter int unsigned W = 3;
  parameter logic [2*W-4:0] SEL [2] = '{3'd5, 3'd6};
endpackage
module top import r_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
