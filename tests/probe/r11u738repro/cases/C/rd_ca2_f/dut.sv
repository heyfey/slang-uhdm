module leaf #(parameter bit U = 0) (output logic [3:0] o, output logic [3:0] p);
  assign o = U;
  assign p = U;
endmodule
module mid #(parameter int unsigned C = 10) (output logic [3:0] o);
  leaf #(.U(C == 11)) l0 (.o(o), .p());
endmodule
module dut (output logic [3:0] o);
  mid m (.o(o));
endmodule
