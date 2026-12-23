// § specparamIsLocalparam562 (verifier v11u562)
// comments between every token of the declaration
module top(input a, output y);
  specparam /* c1 */ d /* c2 */ = /* c3 */ 3 /* c4 */ ;
  wire w = a;
  assign y = w;
endmodule
