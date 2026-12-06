package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
module dut(output logic [71:0] o);
  assign o = {p::f(5, 32), 8'h0};
endmodule
