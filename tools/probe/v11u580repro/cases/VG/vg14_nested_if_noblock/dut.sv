// § genIfUnitParamBindTop580 — RESIDUE: the condition binding is golden's; another object differs
parameter int K = 2;
module top(input logic x, output logic y);
  if (K > 1)
    if (K > 0) begin : a
      assign y = x;
    end
endmodule
