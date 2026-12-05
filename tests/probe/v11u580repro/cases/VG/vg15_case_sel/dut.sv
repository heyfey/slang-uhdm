// § genIfUnitParamBindTop580 — control outside the law (package or module parameter, case/for, program)
parameter int K = 2;
module top(input logic x, output logic y);
  case (K)
    2: begin : a assign y = x; end
    default: begin : b assign y = ~x; end
  endcase
endmodule
