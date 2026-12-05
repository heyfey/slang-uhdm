// § genIfUnitParamBindTop580 — control outside the law (package or module parameter, case/for, program)
module top #(parameter int K = 2)(input logic x, output logic y);
  if (K > 1) begin : a
    assign y = x;
  end else begin : b
    assign y = ~x;
  end
endmodule
