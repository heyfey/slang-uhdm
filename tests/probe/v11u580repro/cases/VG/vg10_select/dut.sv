// § genIfUnitParamBindTop580 — control outside the law (package or module parameter, case/for, program)
parameter logic [3:0] K = 4'b0101;
module top(input logic x, output logic y);
  if (K[0]) begin : a
    assign y = x;
  end else begin : b
    assign y = ~x;
  end
endmodule
