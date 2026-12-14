module dut #(
  parameter int unsigned C [1:0][0:1] = '{default: '{default: 0}}
) (input logic [2:0] id_i, output logic [3:0] s);
  typedef logic [3:0] ent_t;
  typedef ent_t [7:0] map_t;
  function automatic map_t build();
    map_t ret = '0;
    for (int unsigned i = 0; i < 8; ++i)
      ret[i] = (i + 1) % 4;
    for (int unsigned i = 0; i < 2; ++i)
      ret[C[i][0]] = C[i][1];
    return ret;
  endfunction
  localparam map_t T = build();
  assign s = T[id_i];
endmodule
