module dut #(parameter int unsigned W = 2) (input logic [1:0] id_i, output logic [3:0] sel_o);
  typedef enum logic [3:0] {Z0, Z1, Z2, Z3, Z4} ent_t;
  typedef ent_t [2**W-1:0] map_t;
  function automatic map_t build_map();
    map_t ret = '0;
    for (int unsigned i = 0; i < 2**W; ++i)
      ret[i] = ent_t'(i + 1);
    return ret;
  endfunction
  localparam map_t IdTable = build_map();
  assign sel_o = IdTable[id_i];
endmodule
