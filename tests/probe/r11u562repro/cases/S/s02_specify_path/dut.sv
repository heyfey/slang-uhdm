// § specparamIsLocalparam562
// a specify-block specparam in a path delay: listed in the module
module top(input a, output y);
  assign y = a;
  specify
    specparam t = 2;
    (a => y) = t;
  endspecify
endmodule
