// § specparamIsLocalparam562 (verifier v11u562)
// specparam produced by a macro
`define SP(n, v) specparam n = v;
module top(input a, output y);
  `SP(d, 4)
  wire w = a;
  assign y = w;
endmodule
