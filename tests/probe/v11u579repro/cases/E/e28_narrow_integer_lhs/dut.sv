module dut (output integer o);
  localparam logic [1:0][39:0] P = '{40'h12_3456_789A, 40'hFE_DCBA_9876};
  assign o = P[1];
endmodule
