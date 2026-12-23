package p;
  typedef struct packed { int unsigned a; int unsigned b; int unsigned c; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y, c: 1};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam p::cfg_t C = p::f(5, 32);
  assign o = 0;
endmodule
