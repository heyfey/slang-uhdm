module sub #(
  parameter int unsigned G [1:0][0:1] = '{default: 5}
) (input logic [2:0] id_i, output logic [3:0] s);
  typedef logic [3:0] ent_t;
  typedef ent_t [7:0] map_t;
  function automatic map_t build();
    map_t ret = '0;
    for (int unsigned i = 0; i < 2; ++i)
      ret[G[i][0]] = G[i][1];
    return ret;
  endfunction
  localparam map_t T = build();
  assign s = T[id_i];
endmodule
module dut (input logic [2:0] id_i, output logic [3:0] s0, s1);
  sub u0 (.id_i, .s(s0));
  sub #(.G('{'{7, 7}, '{7, 7}})) u1 (.id_i, .s(s1));
endmodule
