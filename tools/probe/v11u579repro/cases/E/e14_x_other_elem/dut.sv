module dut (output logic [7:0] o);
  localparam logic [3:0][7:0] P = '{8'hxx, 8'h2E, 8'h3D, 8'hzz};
  assign o = P[1];
endmodule
