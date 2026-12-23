module dut (output logic [7:0] o);
  localparam logic [1:0][71:0] P = '{72'h0123456789ABCDEF12, 72'hFEDCBA987654321034};
  assign o = P[1];
endmodule
