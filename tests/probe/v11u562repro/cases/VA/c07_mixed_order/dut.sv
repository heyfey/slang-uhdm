// § specparamIsLocalparam562 (verifier v11u562)
// module, block, block, module specparams interleaved
module top(input a, output y);
  specparam m1 = 1;
  wire w = a;
  specify
    specparam s1 = 2;
    (a => y) = (m1, s1);
    specparam s2 = 3;
  endspecify
  specparam m2 = 4;
  assign y = w;
endmodule
