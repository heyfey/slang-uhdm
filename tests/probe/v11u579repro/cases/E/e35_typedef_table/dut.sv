module dut (output logic [7:0] o);
  typedef logic [3:0][7:0] tbl_t;
  localparam tbl_t P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C};
  assign o = P[1];
endmodule
