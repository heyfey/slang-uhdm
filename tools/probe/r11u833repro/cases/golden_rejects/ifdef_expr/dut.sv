// § std2023Default833 boundary: an `ifdef expression (1800-2023). slang reads it at 1800-2023; Surelog v2.3 rejects it (PP0106).
`define A
module top(output logic o);
`ifdef (A && !B)
  assign o = 1'b1;
`else
  assign o = 1'b0;
`endif
endmodule
