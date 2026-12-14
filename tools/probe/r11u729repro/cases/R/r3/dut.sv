module dut (input logic [3:0] i, output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [15:0] map_t;
  function automatic map_t f();
    map_t ret = '0;
    for (int unsigned k = 0; k < 16; ++k)
      ret[k] = k % 4;
    return ret;
  endfunction
  localparam map_t T = f();
  assign o = T[i];
endmodule
