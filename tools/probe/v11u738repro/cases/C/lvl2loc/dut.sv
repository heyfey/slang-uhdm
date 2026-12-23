module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid2 #(parameter bit V = 1'b0) (output logic o);
  localparam bit W = V;
  leaf #(.U(W)) l (.o(o));
endmodule
module mid #(parameter int unsigned C = 10) (output logic o);
  mid2 #(.V(C == 10)) k (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(11)) m1 (.o(b));
endmodule
