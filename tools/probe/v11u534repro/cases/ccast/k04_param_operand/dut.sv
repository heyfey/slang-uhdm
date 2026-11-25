module dut #(parameter int P = 5) (output logic [31:0] y);
  assign y = const'(P);
endmodule
