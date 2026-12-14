module dut (output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [3:0] map_t;
  task automatic t(output logic [3:0] y);
    map_t ret;
    ret = '0;
    ret[1] = 4'd3;
    y = ret[1];
  endtask
  always_comb t(o);
endmodule
