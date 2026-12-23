module dut (output logic [3:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [3:0] map_t;
  if (1) begin : g
    function automatic logic [3:0] f(int k);
      map_t ret;
      ret = '0;
      ret[1] = 4'd3;
      return ret[k];
    endfunction
    assign o = f(1);
  end
endmodule
