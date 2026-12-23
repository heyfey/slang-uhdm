module dut #(parameter bit EN = 1, parameter int A = 3, parameter int B = 0) (output logic o);
  localparam bit V = EN && (A -> B);
  assign o = V;
endmodule
