// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries; must stay rejected
module other(input a, output y);
  assign y = undeclared_x;
endmodule
module top(input a, output y);
  specparam d = 1;
  assign y = a;
endmodule
