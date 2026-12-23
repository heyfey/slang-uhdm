module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 1) (output logic o);
  leaf #(.U((^3'sb111) == C[0])) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(0)) m1 (.o(b));
endmodule
