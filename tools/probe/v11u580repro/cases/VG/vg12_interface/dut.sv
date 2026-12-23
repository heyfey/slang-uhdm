// § genIfUnitParamBindTop580 — RESIDUE: the condition binding is golden's; another object differs
parameter int K = 2;
interface ifc;
  logic s, t;
  if (K > 1) begin : a
    assign t = s;
  end else begin : b
    assign t = ~s;
  end
endinterface
module top(input logic x, output logic y);
  ifc i0();
  assign i0.s = x;
  assign y = i0.t;
endmodule
