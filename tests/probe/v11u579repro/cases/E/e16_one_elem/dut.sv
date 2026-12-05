module dut (output logic [7:0] o);
  localparam logic [0:0][7:0] P = '{8'h5A};
  assign o = P[0];
endmodule
