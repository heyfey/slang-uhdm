// § specparamIsLocalparam562 (verifier v11u562)
// default_nettype none
`default_nettype none
module top(input wire a, output wire y);
  specparam d = 1;
  assign y = a;
endmodule
`default_nettype wire
