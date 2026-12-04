// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries; must stay rejected
module top(input a, output y);
  parameter P = 1;
  specify
    specparam P = 2;
    (a => y) = P;
  endspecify
  assign y = a;
endmodule
