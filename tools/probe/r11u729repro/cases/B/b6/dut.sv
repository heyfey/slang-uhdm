module dut (output logic [3:0] o);
  typedef enum logic [3:0] {A0, A1} ent_t;
  typedef ent_t [3:0] map_t;
  function automatic logic [3:0] f(int k);
    map_t ret;
    ret = '0;
    ret[1] = A1;
    return ret[k];
  endfunction
  assign o = f(1);
endmodule
