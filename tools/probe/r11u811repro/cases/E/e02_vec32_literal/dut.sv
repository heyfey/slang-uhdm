module dut(output logic [7:0] o);
  localparam logic [31:0] TBL [3] = '{default: 5};
  assign o = TBL[0];
endmodule
