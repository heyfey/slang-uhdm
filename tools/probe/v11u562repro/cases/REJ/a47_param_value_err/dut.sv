// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries; must stay rejected
module top(input a, output y);
  specparam d = 1;
  localparam L = d;
  assign y = a;
endmodule
