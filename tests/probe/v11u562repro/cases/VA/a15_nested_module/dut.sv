// § specparamIsLocalparam562 (verifier v11u562)
// specparam in a nested module
module top(input a, output y);
  module inner(input i, output o);
    specparam d = 2;
    assign o = i;
  endmodule
  inner u(a, y);
endmodule
