package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t g(int unsigned x, int unsigned y);
    g = {y, x};
  endfunction
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
    f = g(x, y);
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
