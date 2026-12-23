module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 10, parameter int unsigned D = 3) (output logic o);
  leaf #(.U((C == 10) == (D == 3))) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.D(4)) m1 (.o(b));
endmodule
