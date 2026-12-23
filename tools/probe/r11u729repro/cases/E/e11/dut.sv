module dut (input logic [1:0] id_i, output logic [3:0] sel_o);
  typedef logic [3:0] ent_t;
  typedef logic [3:0][3:0] map_t;
  typedef map_t map2_t;
  function automatic map2_t build_map();
    map2_t ret;
    ret = '0;
    for (int unsigned i = 0; i < 4; ++i)
      ret[i] = i + 1;
    return ret;
  endfunction
  localparam map2_t IdTable = build_map();
  assign sel_o = IdTable[id_i];
endmodule
