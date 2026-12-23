module dut #(parameter int W = 1) (output logic [7:0] o);
  localparam logic [11:0] V = 12'hA53;
  localparam logic [11:0] TBL [3] = '{default: V};
  assign o = V[7:0];
endmodule
