// § specparamIsLocalparam562 (verifier v11u562)
// specparam in a macromodule
macromodule top(input a, output y);
  specparam d = 1;
  assign y = a;
endmodule
