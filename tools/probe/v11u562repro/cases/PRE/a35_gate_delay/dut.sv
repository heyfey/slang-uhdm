// § specparamIsLocalparam562 (verifier v11u562)
// pre-existing: the localparam control is NOT_EQUAL too
module top(input a, b, output y);
  specparam d = 2;
  and #d g(y, a, b);
endmodule
