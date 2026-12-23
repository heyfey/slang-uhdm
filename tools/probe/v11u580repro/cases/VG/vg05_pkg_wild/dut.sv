// § genIfUnitParamBindTop580 — RESIDUE: the condition binding is golden's; another object differs
package p; parameter int K = 2; endpackage
import p::*;
module top(input logic x, output logic y);
  if (K > 1) begin : a
    assign y = x;
  end else begin : b
    assign y = ~x;
  end
endmodule
