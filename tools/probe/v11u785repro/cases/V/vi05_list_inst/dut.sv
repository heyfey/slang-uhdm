// § ternArmInsideRange785v: an inside arm over plain elements at a select Lhs of an instance (the base's s06 residue: the law abstains)
module leaf #(parameter int K = 1) (output logic o);
  logic [31:0] mem [2];
  assign mem[1] = (K == 1) ? (5 inside {1, 5, 9}) : '0;
  assign o = 1'b0;
endmodule
module top (output logic o);
  leaf u0 (.o(o));
endmodule
