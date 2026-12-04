// § specparamIsLocalparam562 (verifier v11u562)
// pre-existing: the localparam control is NOT_EQUAL too
module top(input a, output y);
  specparam r = 1.5 * 2;
  specparam s = "hello";
  assign y = a;
endmodule
