module dut (output logic [7:0] o);
  localparam logic signed [3:0][7:0] P = '{8'h9F, 8'hAE, 8'h3D, 8'h4C};
  assign o = P[3];
endmodule
