module dut (output logic [63:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [15:0] map_t;
  localparam map_t P = 64'h0123456789abcdef;
  assign o = P;
endmodule
