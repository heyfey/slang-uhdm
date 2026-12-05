module dut (output bit [3:0] o);
  localparam logic [3:0][7:0] P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C};
  assign o = P[2];
endmodule
