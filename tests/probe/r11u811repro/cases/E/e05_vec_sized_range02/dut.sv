module dut(output logic [7:0] o);
  localparam logic [11:0] TBL [0:2] = '{default: 12'hA53};
  assign o = 8'h0;
endmodule
