module dut (output logic [31:0] o);
  typedef logic [7:0] e_t;
  localparam e_t [1:0][1:0] P = 32'h01020304;
  assign o = P;
endmodule
