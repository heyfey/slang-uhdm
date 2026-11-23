// § hpLitIdxElemBitSel518: verifier grid vb case in_function (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] v; endinterface
module top(input logic [7:0] a, output logic y); bif f[2](); assign f[1].v = a;
  function automatic logic g(); return f[1].v[4]; endfunction
  assign y = g(); endmodule
