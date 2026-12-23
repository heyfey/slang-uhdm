module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter logic [63:0] C = 64'h8000_0000_0000_0000) (output logic o);
  leaf #(.U(C > 64'h1)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(64'h0)) m1 (.o(b));
endmodule
