module dut (output logic [15:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [3:0] map_t;
  localparam map_t P = 5;
  assign o = P;
endmodule
