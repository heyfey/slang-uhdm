// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries; must stay rejected
module ch #(parameter W = 1)(input a, output y);
  assign y = a;
endmodule
module top(input a, output y);
  specparam d = 2;
  ch #(.W(d)) u(a, y);
endmodule
