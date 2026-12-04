// § specparamIsLocalparam562 (verifier v11u562)
// pre-existing: the localparam control is NOT_EQUAL too
module top(input a, output y);
  specparam a1 = 1, b1 = a1:a1:a1;
  assign y = a;
endmodule
