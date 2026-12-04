// § specparamIsLocalparam562 (verifier v11u562)
// attribute on the specparam
module top(input a, output y);
  (* keep = 1 *) specparam d = 1;
  assign y = a;
endmodule
