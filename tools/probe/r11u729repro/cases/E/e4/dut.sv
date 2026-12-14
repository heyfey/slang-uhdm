module dut (input logic [1:0] id_i, output logic [3:0] sel_o);
  typedef logic [3:0] ent_t;
  function automatic ent_t [3:0] build_map();
    ent_t [3:0] ret;
    ret = '0;
    for (int unsigned i = 0; i < 4; ++i)
      ret[i] = i + 1;
    return ret;
  endfunction
  localparam ent_t [3:0] IdTable = build_map();
  assign sel_o = IdTable[id_i];
endmodule
