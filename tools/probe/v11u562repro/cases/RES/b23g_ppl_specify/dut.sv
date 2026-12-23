// § specparamIsLocalparam562 (verifier v11u562)
// residue
module top #(parameter P = 3)(input a, output y);
  assign y = a;
  specify
    specparam t = 2;
    (a => y) = t;
  endspecify
  localparam L = 4;
endmodule
