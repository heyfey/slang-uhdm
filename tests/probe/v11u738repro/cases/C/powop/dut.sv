module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 10) (output logic o);
  leaf #(.U(2**C == 1024)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(2)) m1 (.o(b));
endmodule
