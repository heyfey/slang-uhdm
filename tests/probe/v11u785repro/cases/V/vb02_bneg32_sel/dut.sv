// § ternArmBitNegVal785v: `~` of a 32-bit literal at a select Lhs of an instance
module leaf #(parameter int K = 1) (output logic o);
  logic [31:0] mem [2];
  assign mem[1] = (K == 1) ? (~32'd5) : '0;
  assign o = 1'b0;
endmodule
module top (output logic o);
  leaf u0 (.o(o));
endmodule
