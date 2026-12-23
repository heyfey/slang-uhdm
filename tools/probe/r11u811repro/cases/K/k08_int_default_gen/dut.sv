module dut(output logic [7:0] o);
  localparam int K = 5;
  if (1) begin : g
    localparam int TBL [3] = '{default: K};
  end
  assign o = K;
endmodule
