module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter logic [31:0] C = 32'hFFFF_FFFF) (output logic o);
  leaf #(.U(C == 32'hFFFF_FFFF)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(32'h0)) m1 (.o(b));
endmodule
