// § specparamIsLocalparam562 (verifier v11u562)
// three declarators on three lines
module top(input a, output y);
  specparam a1 = 1,
            b1 = 2,
            c1 = 3;
  wire w = a;
  assign y = w;
endmodule
