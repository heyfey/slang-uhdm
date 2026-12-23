// § specparamIsLocalparam562 (verifier v11u562)
// slang rejects on both binaries; must stay rejected
module top(input a, output y);
  specparam d = 1;
  if (d == 1) begin : g
    assign y = a;
  end
endmodule
