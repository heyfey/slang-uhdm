// § specparamIsLocalparam562 (verifier v11u562)
// localparam, specparam, parameter on one line
module top(input a, output y);
  localparam L = 1; specparam d = 2; parameter P = 3;
  assign y = a;
endmodule
