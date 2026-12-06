package p;
  typedef logic [3:0][7:0] cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{4{x[7:0]}};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
