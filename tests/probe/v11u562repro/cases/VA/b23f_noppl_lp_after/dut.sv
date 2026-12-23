// § specparamIsLocalparam562 (verifier v11u562)
// no port list, localparam after the specparam
module top(input a, output y);
  specparam d = 1;
  localparam L = 5;
  assign y = a;
endmodule
