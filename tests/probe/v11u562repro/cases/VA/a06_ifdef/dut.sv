// § specparamIsLocalparam562 (verifier v11u562)
// specparam under an ifdef/else
`define HAVE_SP
module top(input a, output y);
`ifdef HAVE_SP
  specparam d = 1;
`else
  specparam d = 2;
`endif
  assign y = a;
endmodule
