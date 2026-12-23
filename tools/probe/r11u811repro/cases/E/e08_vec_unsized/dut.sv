module dut(output logic [7:0] o);
  localparam logic [11:0] TBL [3] = '{default: '1};
  assign o = 8'h0;
endmodule
