module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter logic [39:0] C = 40'h80_0000_0000) (output logic o);
  leaf #(.U(8'(C >> 32) == 8'h80)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(40'h0)) m1 (.o(b));
endmodule
