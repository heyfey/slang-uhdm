module dut #(parameter int W = 1) (output logic [7:0] o);
  localparam int K = 5;
  localparam int TBL [3] = '{default: K};
  assign o = K;
endmodule
