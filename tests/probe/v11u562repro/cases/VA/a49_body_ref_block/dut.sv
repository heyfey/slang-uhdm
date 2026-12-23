// § specparamIsLocalparam562 (verifier v11u562)
// module body reads a specify-block specparam as a delay
module top(input a, output y);
  specify
    specparam t = 2;
    (a => y) = t;
  endspecify
  assign #t y = a;
endmodule
