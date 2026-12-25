// § arrElemBoundReduceEnc826: `W+0` over an unsigned W stays UINT:3, at
// the span of `W` (the base spanned the whole bound).
package r_pkg;
  parameter int unsigned W = 3;
  parameter logic [W+0:0] SEL [2] = '{4'd5, 4'd6};
endpackage
module top import r_pkg::*; (output logic o);
  assign o = 1'b0;
endmodule
