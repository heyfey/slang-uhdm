module dut (output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [1:0][3:0] map_t;
  function automatic logic [3:0] f(int k);
    map_t ret;
    ret = '0;
    ret[1][1] = 4'd3;
    return ret[0][k];
  endfunction
  assign o = f(1);
endmodule
