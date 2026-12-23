module leaf #(parameter bit U = 0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 10) (output logic [3:0] o);
  leaf #(.U(C == 10)) l0 (.o(o));
  leaf #(.U(C == 10)) l1 (.o());
endmodule
module dut (output logic [3:0] o);
  mid m (.o(o));
endmodule
