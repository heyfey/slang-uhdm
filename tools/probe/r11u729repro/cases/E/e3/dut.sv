module dut #(parameter int unsigned W = 2) (input logic [1:0] id_i, output logic [3:0] sel_o);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**W-1:0] map_t;
  function automatic map_t build_map();
    map_t ret;
    ret = '0;
    for (int unsigned i = 0; i < 2**W; ++i)
      ret[i] = i + 1;
    return ret;
  endfunction
  localparam map_t IdTable = build_map();
  assign sel_o = IdTable[id_i];
endmodule
