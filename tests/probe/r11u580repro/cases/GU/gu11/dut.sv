// § genIfUnitParamBindTop580 — control, a package parameter: never bound
package pk; parameter int unsigned P = 4; endpackage
module top import pk::*; (output logic [3:0] o);
  if (P == 0) begin : a
    assign o = 0;
  end else begin : b
    assign o = 1;
  end
endmodule
