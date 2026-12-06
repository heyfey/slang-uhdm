package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic int unsigned g(int unsigned x);
    g = x + 1;
  endfunction
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: g(x), b: y};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
