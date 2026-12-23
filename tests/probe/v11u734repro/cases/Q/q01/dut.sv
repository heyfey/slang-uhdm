module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 10) (output logic o);
  leaf #(.U(C == 10)) l (.o(o));
endmodule
module dut (output logic o);
  mid m (.o(o));
endmodule
