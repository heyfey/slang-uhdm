module dut (output logic [7:0] o);
  localparam logic [1:0][64:0] P = '{65'h0123456789ABCDEF, 65'hFEDCBA9876543210};
  assign o = P[1];
endmodule
