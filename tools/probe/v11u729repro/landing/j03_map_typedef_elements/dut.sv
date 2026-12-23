package pk;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
endpackage
module dut #(parameter int unsigned IW = 3) (input logic [IW-1:0] id_i, output logic [3:0] o [9]);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**IW-1:0] map_t;
  typedef map_t map2_t;
  typedef ent_t [1:0][3:0] map2d_t;
  typedef pk::e_t [2**IW-1:0] emap_t;
  typedef pk::s_t [2**IW-1:0] smap_t;
  typedef logic [2**IW-1:0][3:0] kmap_t;
  typedef ent_t [0:2**IW-1] amap_t;
  function automatic map_t f0();
    map_t ret = '0;
    for (int unsigned i = 0; i < 2**IW; ++i) ret[i] = 4'(i + 1);
    return ret;
  endfunction
  function automatic map2_t f1();
    map2_t ret = '0;
    for (int unsigned i = 0; i < 2**IW; ++i) ret[i] = 4'(i + 2);
    return ret;
  endfunction
  function automatic map2d_t f2();
    map2d_t ret = '0;
    for (int unsigned i = 0; i < 2; ++i)
      for (int unsigned j = 0; j < 4; ++j) ret[i][j] = 4'(i + j);
    return ret;
  endfunction
  function automatic emap_t f3();
    emap_t ret = '0;
    for (int unsigned i = 0; i < 2**IW; ++i) ret[i] = pk::e_t'(i % 3);
    return ret;
  endfunction
  function automatic smap_t f4();
    smap_t ret = '0;
    for (int unsigned i = 0; i < 2**IW; ++i) ret[i] = 4'(i);
    return ret;
  endfunction
  function automatic kmap_t f5();
    kmap_t ret = '0;
    for (int unsigned i = 0; i < 2**IW; ++i) ret[i] = 4'(i + 3);
    return ret;
  endfunction
  function automatic amap_t f6();
    amap_t ret = '0;
    for (int unsigned i = 0; i < 2**IW; ++i) ret[i] = 4'(i + 4);
    return ret;
  endfunction
  function automatic map_t f7();
    map_t r;
    for (int unsigned i = 0; i < 2**IW; ++i) r[i] = 4'(i + 5);
    return r;
  endfunction
  localparam map_t T0 = f0();
  localparam map2_t T1 = f1();
  localparam map2d_t T2 = f2();
  localparam emap_t T3 = f3();
  localparam smap_t T4 = f4();
  localparam kmap_t T5 = f5();
  localparam amap_t T6 = f6();
  localparam map_t T7 = f7();
  map_t v;
  assign v = T0;
  assign o[0] = T0[id_i];
  assign o[1] = T1[id_i];
  assign o[2] = T2[id_i[0]][id_i[2:1]];
  assign o[3] = 4'(T3[id_i]);
  assign o[4] = T4[id_i];
  assign o[5] = T5[id_i];
  assign o[6] = T6[id_i];
  assign o[7] = T7[id_i];
  assign o[8] = v[id_i];
endmodule
