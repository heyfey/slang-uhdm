module dut(output logic [7:0] o);
  localparam int unsigned TBL [3] = '{default: 5};
  assign o = TBL[0];
endmodule
