// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries; must stay rejected
module top(input a, b, output y, z);
  specify
    specparam t = 2;
    (a => y) = t;
  endspecify
  specify
    specparam t = 3;
    (b => z) = t;
  endspecify
  assign y = a;
  assign z = b;
endmodule
