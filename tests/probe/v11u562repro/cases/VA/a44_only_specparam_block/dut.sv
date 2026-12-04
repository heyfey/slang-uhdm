// § specparamIsLocalparam562 (verifier v11u562)
// specify block that holds only a specparam
module top(input a, output y);
  specify
    specparam t = 2;
  endspecify
  assign y = a;
endmodule
