// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries (used before its declaration)
module top(input a, output y);
  assign #d y = a;
  specparam d = 2;
endmodule
