module leaf #(parameter bit U = 0) (output logic o);
  assign o = U;
endmodule
module mid #(parameter int unsigned C = 10) (output logic [3:0] o);
  leaf #(.U(C == 10)) l0 (.o(o));
endmodule
module dut (output logic [3:0] o, output logic [3:0] o2);
  mid m (.o(o));
  mid #(.C(3)) m2 (.o(o2));
endmodule
