// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries; must stay rejected
module top(input a, output y);
  assign y = a;
  specify
    (a => y) = d;
  endspecify
  specparam d = 1;
endmodule
