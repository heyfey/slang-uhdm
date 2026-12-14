module dut (output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [3:0] map_t;
  always_comb begin
    map_t ret;
    ret = '0;
    ret[1] = 4'd3;
    o = ret[1];
  end
endmodule
