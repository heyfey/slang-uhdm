module dut (output logic [7:0] o);
  localparam logic [4:1][7:0] P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C};
  assign o = P[2];
endmodule
