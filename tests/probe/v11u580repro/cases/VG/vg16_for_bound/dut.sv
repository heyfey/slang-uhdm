// § genIfUnitParamBindTop580 — control outside the law (package or module parameter, case/for, program)
parameter int K = 2;
module top(input logic [3:0] x, output logic [3:0] y);
  for (genvar i = 0; i < K; i++) begin : g
    assign y[i] = x[i];
  end
endmodule
