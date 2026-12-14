module dut (output logic [15:0] o, output logic [7:0] o2);
  typedef logic [3:0] ent_t;
  typedef ent_t [3:0] map_t;
  typedef ent_t [1:0] map2_t;
  map_t v;
  map2_t w;
  assign v = '0;
  assign w = '0;
  assign o = v;
  assign o2 = w;
endmodule
