module dut (output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t map_t;
  function automatic logic [3:0] f(int k);
    map_t ret;
    ret = '0;
    ret = 4'd3;
    return ret;
  endfunction
  assign o = f(1);
endmodule
