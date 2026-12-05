module dut (output logic [7:0] o);
  typedef logic [31:0] w_t;
  localparam logic [3:0][7:0] P = w_t'(32'h1F2E3D4C);
  assign o = P[1];
endmodule
