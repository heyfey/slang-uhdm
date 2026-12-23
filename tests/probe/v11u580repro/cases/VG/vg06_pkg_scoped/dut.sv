// § genIfUnitParamBindTop580 — control outside the law (package or module parameter, case/for, program)
package p; parameter int K = 2; endpackage
module top(input logic x, output logic y);
  if (p::K > 1) begin : a
    assign y = x;
  end else begin : b
    assign y = ~x;
  end
endmodule
