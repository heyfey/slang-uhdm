// v11u506 VS/s15_paren_expr: attack grid of pass 506 (s15_paren_expr).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 4) (output logic [15:0] o);
  assign o = W'((8'd200 + 8'd100));
endmodule
