module dut (output logic [15:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [3:0] map_t;
  map_t v;
  assign v = '0;
  assign o = v;
endmodule
