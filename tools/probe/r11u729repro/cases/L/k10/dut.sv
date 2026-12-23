module dut (output logic [63:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [15:0] map_t;
  function automatic map_t f();
    map_t r;
    r = 0;
    return r;
  endfunction
  localparam map_t P = f();
  assign o = P;
endmodule
