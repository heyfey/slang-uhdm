module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter logic [5:0] C = 6'd7) (output logic o);
  leaf #(.U($bits(C) == 6)) l (.o(o));
endmodule
module dut (output logic a, output logic b);
  mid m0 (.o(a));
  mid #(.C(6'd1)) m1 (.o(b));
endmodule
