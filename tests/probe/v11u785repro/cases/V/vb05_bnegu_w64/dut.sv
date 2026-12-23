// § ternArmBitNegVal785v: `~` of an unsized literal at a 64-bit whole-signal Lhs
module top #(parameter int K = 1) (output logic [63:0] y);
  assign y = (K == 1) ? (~5) : '0;
endmodule
