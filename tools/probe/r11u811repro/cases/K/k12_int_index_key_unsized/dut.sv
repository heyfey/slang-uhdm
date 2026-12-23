module dut(output logic [7:0] o);
  localparam int K = 5;
  localparam int TBL [3] = '{1: K, default: 0};
  assign o = K;
endmodule
