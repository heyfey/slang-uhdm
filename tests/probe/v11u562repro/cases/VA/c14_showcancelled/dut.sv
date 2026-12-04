// § specparamIsLocalparam562 (verifier v11u562)
// showcancelled and pulsestyle beside the specparam
module top(input a, output y);
  assign y = a;
  specify
    specparam t = 1;
    showcancelled y;
    pulsestyle_ondetect y;
    (a => y) = t;
  endspecify
endmodule
