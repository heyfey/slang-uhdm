module dut (output logic [3:0] o);
  localparam logic [3:0][7:0] P = 32'h1F2E3D4C;
  assign o = P[2];
endmodule
