package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
module dut(input logic [63:0] i, output logic o);
  assign o = i[p::f(1, 2).b];
endmodule
