module dut (input logic [3:0] i, output logic [3:0] o, output logic [3:0] o2);
  typedef logic [3:0] ent_t;
  typedef ent_t [15:0] map_t;
  function automatic map_t f();
    map_t ret;
    ret = 0;
    ret[1] = 3;
    return ret;
  endfunction
  localparam map_t T = f();
  localparam map_t U = f();
  assign o = T[i];
  assign o2 = U[i];
endmodule
