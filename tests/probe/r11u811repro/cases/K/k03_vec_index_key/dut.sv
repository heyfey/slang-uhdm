module dut(output logic [7:0] o);
  localparam logic [7:0] K = 8'hA5;
  localparam logic [7:0] TBL [2] = '{0: K, 1: 8'h1};
  assign o = K;
endmodule
