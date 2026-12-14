module dut #(parameter int W = 2) (output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef logic [2**W-1:0][3:0] map_t;
  function automatic map_t f();
    map_t ret = '0;
    ret[1] = 4'd3;
    return ret;
  endfunction
  localparam map_t T = f();
  assign o = T[1];
endmodule
