// § specparamIsLocalparam562 (verifier v11u562)
// parameter port list, localparam before the specparam
module top #(parameter P = 3)(input a, output y);
  localparam L = P;
  specparam d = 1;
  assign y = a;
endmodule
