module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter logic [71:0] C = 72'h10_0000_0000_0000_0000) (output logic o);
  leaf #(.U(8'(C[71:64]) == 8'h10)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(72'h0)) m1 (.o(b));
endmodule
