// § specparamIsLocalparam562 (verifier v11u562)
// pre-existing: the localparam control is NOT_EQUAL too
module top(input a, output y);
  specparam d = 1;
  wire [1:0] w = 8'hff;
  assign y = a & w[0];
endmodule
