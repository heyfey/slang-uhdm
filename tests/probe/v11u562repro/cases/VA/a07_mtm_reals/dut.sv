// § specparamIsLocalparam562 (verifier v11u562)
// min:typ:max of three different reals in a specify block
module top(input a, output y);
  specify
    specparam t = 1.0:2.5:3.0;
    (a => y) = t;
  endspecify
  assign y = a;
endmodule
