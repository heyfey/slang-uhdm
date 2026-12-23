module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 15) (output logic o);
  leaf #(.U(C / 3 == 5)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(2)) m1 (.o(b));
endmodule
