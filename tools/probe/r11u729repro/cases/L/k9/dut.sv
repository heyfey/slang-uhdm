module dut (output logic [63:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [15:0] map_t;
  function automatic map_t f();
    map_t r;
    r = 0;
    for (int i = 0; i < 4; i++) r[i] = 4'(i);
    return r;
  endfunction
  localparam logic [63:0] P = f();
  assign o = P;
endmodule
