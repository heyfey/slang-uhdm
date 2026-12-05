module dut #(parameter int K = 2) (output logic [7:0] o);
  localparam logic [3:0][7:0] P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C};
  assign o = P[K-1];
endmodule
