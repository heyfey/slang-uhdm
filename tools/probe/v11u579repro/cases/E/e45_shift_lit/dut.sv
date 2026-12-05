module dut (output logic [7:0] o);
  localparam logic [1:0][7:0] P = 16'h5 << 8;
  assign o = P[1];
endmodule
