module dut (output logic [15:0] o);
  localparam logic [3:0][7:0] P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C};
  assign o[7:0] = P[1];
  assign o[15:8] = P[0];
endmodule
