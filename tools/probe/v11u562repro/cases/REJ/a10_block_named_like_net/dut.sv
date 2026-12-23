// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries; must stay rejected
module top(input a, output y);
  wire t = a;
  specify
    specparam t = 2;
    (a => y) = t;
  endspecify
  assign y = t;
endmodule
