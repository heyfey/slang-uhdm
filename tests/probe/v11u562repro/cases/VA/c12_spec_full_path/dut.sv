// § specparamIsLocalparam562 (verifier v11u562)
// full-connection path
module top(input [1:0] a, output [1:0] y);
  assign y = a;
  specify
    specparam t = 4;
    (a *> y) = t;
  endspecify
endmodule
