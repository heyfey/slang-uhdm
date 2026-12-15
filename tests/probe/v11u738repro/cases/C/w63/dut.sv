module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter logic [62:0] C = 63'h4000_0000_0000_0000) (output logic o);
  leaf #(.U(C > 63'h1)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(63'h0)) m1 (.o(b));
endmodule
