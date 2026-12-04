// § specparamIsLocalparam562 (verifier v11u562)
// pre-existing: the localparam control is NOT_EQUAL too
module top(input a, output y);
  specparam d = 2;
  parameter G = 1;
  if (G == 1) begin : g
    assign #d y = a;
  end
endmodule
