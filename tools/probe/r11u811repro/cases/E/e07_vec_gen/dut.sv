module dut(output logic [7:0] o);
  if (1) begin : g
    localparam logic [11:0] TBL [3] = '{default: 12'hA53};
  end
  assign o = 8'h0;
endmodule
