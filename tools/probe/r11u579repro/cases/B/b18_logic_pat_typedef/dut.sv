module dut (output logic [7:0] o);
  typedef logic [7:0] byte_t;
  localparam byte_t [3:0] P = '{8'd1, 8'd2, 8'd3, 8'd4};
  assign o = P[2];
endmodule
