// § specparamIsLocalparam562 (verifier v11u562)
// non-ANSI header
module top(a, y);
  input a;
  output y;
  specparam d = 1;
  assign y = a;
endmodule
