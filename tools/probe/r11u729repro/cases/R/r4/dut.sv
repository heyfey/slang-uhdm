module dut (input logic [3:0] i, output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [15:0] map_t;
  function automatic map_t f();
    map_t ret;
    ret = 0;
    for (int i = 0; i < 4; i++) ret[i] = 4'(i);
    return ret;
  endfunction
  localparam map_t T = f();
  assign o = T[i];
endmodule
