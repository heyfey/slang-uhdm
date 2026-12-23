// § specparamIsLocalparam562 (verifier v11u562)
// pre-existing: the localparam control is NOT_EQUAL too
module top(input a, output y);
  specparam n = -1, u = 'b1, h = 8'hFF;
  assign y = a;
endmodule
