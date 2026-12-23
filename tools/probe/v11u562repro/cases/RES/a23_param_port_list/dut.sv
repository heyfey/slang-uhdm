// § specparamIsLocalparam562 (verifier v11u562)
// residue
module top #(parameter P = 3)(input a, output y);
  specparam d = 1;
  localparam L = P;
  assign y = a;
endmodule
