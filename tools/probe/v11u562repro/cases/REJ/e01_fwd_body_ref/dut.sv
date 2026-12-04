// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries (used before its declaration)
module top(input a, output y);
  assign #t y = a;
  specify
    specparam t = 2;
    (a => y) = t;
  endspecify
endmodule
