module dut (input logic [3:0] i, output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [15:0] map_t;
  function automatic map_t f();
    map_t ret;
    ret = 0;
    ret[1] = 3;
    return ret;
  endfunction
  function automatic map_t g();
    map_t r2;
    r2 = 0;
    r2[2] = 1;
    return r2;
  endfunction
  localparam map_t T = f();
  localparam map_t U = g();
  assign o = T[i] ^ U[i];
endmodule
