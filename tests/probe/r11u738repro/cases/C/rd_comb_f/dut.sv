module leaf #(parameter bit U = 0) (output logic [3:0] o);
  always_comb o = U;
endmodule
module mid #(parameter int unsigned C = 10) (output logic [3:0] o);
  leaf #(.U(C == 11)) l0 (.o(o));
endmodule
module dut (output logic [3:0] o);
  mid m (.o(o));
endmodule
