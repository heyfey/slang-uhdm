module dut (output logic [63:0] o, output logic [63:0] o2);
  typedef logic [3:0] ent_t;
  typedef ent_t [15:0] map_t;
  function automatic map_t f();
    map_t r;
    r = 0;
    for (int i = 0; i < 4; i++) r[i] = 4'(i);
    return r;
  endfunction
  localparam map_t P = f();
  localparam map_t Q = f();
  assign o = P;
  assign o2 = Q;
endmodule
