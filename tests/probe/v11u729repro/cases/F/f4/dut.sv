module dut #(parameter int unsigned W = 4) (input logic [3:0] i, output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**W-1:0] map_t;
  function automatic map_t f();
    map_t ret = '0;
    for (int unsigned k = 0; k < 2**W; ++k)
      ret[k] = k % 4;
    return ret;
  endfunction
  localparam map_t T = f();
  localparam map_t U = f();
  assign o = T[i] ^ U[i];
endmodule
