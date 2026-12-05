module dut (output logic [7:0] o);
  localparam logic [1:0][63:0] P = '{64'h0123456789ABCDEF, 64'hFEDCBA9876543210};
  assign o = P[1];
endmodule
