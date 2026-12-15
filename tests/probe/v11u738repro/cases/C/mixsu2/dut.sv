module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int C = 5) (output logic o);
  leaf #(.U(C < 32'hFFFF_FFF0)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(32'h7FFF_FFFF)) m1 (.o(b));
endmodule
