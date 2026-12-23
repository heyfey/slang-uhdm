module dut #(parameter int P = 1) (output logic [2:0][63:0] pv);
  assign pv = '{P, P + 1, 3};
endmodule
