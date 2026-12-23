// § genIfUnitParamBindTop580 — RESIDUE: the condition binding is golden's; another object differs
parameter int K = 2;
module top(input logic x, output logic y);
  function automatic int f(int v); return v + 1; endfunction
  if (f(K) > 2) begin : a
    assign y = x;
  end else begin : b
    assign y = ~x;
  end
endmodule
