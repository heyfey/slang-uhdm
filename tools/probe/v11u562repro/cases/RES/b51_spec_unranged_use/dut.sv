// § specparamIsLocalparam562 (verifier v11u562)
// residue
module top(input a, output [7:0] y);
  specparam m = 8'h5A;
  assign y = m;
endmodule
