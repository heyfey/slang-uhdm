// § specparamIsLocalparam562 (verifier v11u562)
// residue
module top(input a, output y);
  assign y = a;
  specify
    specparam PATHPULSE$ = (1), t = 2;
    (a => y) = t;
  endspecify
endmodule
