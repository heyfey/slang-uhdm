// § specparamIsLocalparam562 (verifier v11u562)
// with the continuation-port rewrite of pass 527 in the same module
module top(input logic [7:0] a, b [3:0], output y);
  specparam d = 1;
  specify
    specparam t = 2;
  endspecify
  assign y = a[0];
endmodule
