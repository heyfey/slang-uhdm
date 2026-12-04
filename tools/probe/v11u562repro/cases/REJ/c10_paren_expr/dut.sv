// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries
module top(input a, output y);
  specparam d = (1 + 2) * 3;
  assign y = a;
endmodule
