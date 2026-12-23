// § specparamIsLocalparam562 (verifier v11u562)
// real specparam as a delay under a timescale
`timescale 1ns/1ps
module top(input a, output y);
  specparam d = 1.25;
  assign #d y = a;
endmodule
