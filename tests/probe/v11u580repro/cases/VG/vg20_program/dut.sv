// § genIfUnitParamBindTop580 — control outside the law (package or module parameter, case/for, program)
parameter int K = 2;
program prg(input logic x);
  if (K > 1) begin : a
    initial $display(x);
  end
endprogram
module top(input logic x);
  prg pp(.x(x));
endmodule
