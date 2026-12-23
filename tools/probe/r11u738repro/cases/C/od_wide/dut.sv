module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 10) (output logic [3:0] o);
  leaf #(.U(C == 64'hffff_ffff_ffff_ffff)) l0 (.o(o));
endmodule
module dut (output logic [3:0] o);
  mid m (.o(o));
endmodule
