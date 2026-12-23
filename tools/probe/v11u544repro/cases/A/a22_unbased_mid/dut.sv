module dut #(parameter int P = 2) (output logic [3:0][7:0] w);
  assign w = '{P, '1, 8'd2, '0};
endmodule
