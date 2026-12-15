module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter logic [3:0] C = 4'hF) (output logic o);
  leaf #(.U({C, 1'b0} == 5'd30)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(4'h3)) m1 (.o(b));
endmodule
