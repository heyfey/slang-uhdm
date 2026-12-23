module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter logic [32:0] C = 33'h1_0000_0000) (output logic o);
  leaf #(.U(~|C == 1'b0)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(33'h0)) m1 (.o(b));
endmodule
