// § specparamIsLocalparam562 (verifier v11u562)
// path delay reads the block specparam before its declaration
module top(input a, output y);
  specify
    (a => y) = t;
    specparam t = 2;
  endspecify
  assign y = a;
endmodule
