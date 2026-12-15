module leaf #(parameter bit U = 1'b0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 10) (output logic [3:0] o);
  leaf #(.U(C < 33'h1_0000_0000)) l0 (.o(o));
endmodule
module dut (output logic [3:0] o);
  mid m (.o(o));
endmodule
