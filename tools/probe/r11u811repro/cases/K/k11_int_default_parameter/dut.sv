module dut(output logic [7:0] o);
  parameter int K = 5;
  parameter int TBL [3] = '{default: K};
  assign o = K;
endmodule
