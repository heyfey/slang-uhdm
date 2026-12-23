module dut (output logic [15:0] o);
  typedef logic [3:0] ent0_t;
  typedef ent0_t ent_t;
  typedef ent_t [3:0] map_t;
  function automatic map_t f();
    map_t r;
    r = 0;
    return r;
  endfunction
  localparam map_t P = 5;
  map_t v;
  assign v = f();
  assign o = v ^ P;
endmodule
