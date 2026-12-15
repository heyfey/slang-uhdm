module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int C = 5, parameter int unsigned D = 3) (output logic o);
  leaf #(.U(C > D)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(2)) m1 (.o(b));
endmodule
