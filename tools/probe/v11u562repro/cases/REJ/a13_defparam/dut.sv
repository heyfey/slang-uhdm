// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries; must stay rejected
module ch(input a, output y);
  specparam d = 5;
  assign y = a;
endmodule
module top(input a, output y);
  ch u(a, y);
  defparam u.d = 3;
endmodule
