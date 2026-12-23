module dut #(
  parameter logic [31:0] G [1:0][0:1] = '{default: 5}
) (input logic [2:0] id_i, output logic [3:0] s);
  typedef logic [3:0] ent_t;
  typedef ent_t [7:0] map_t;
  function automatic map_t build(input int unsigned sel);
    map_t ret = '0;
    for (int unsigned i = 0; i < 2; ++i)
      if (sel == 1)
        ret[G[i][0]] = G[i][1];
      else
        ret[i] = 4'd2;
    return ret;
  endfunction
  localparam map_t T = build(0);
  assign s = T[id_i];
endmodule
