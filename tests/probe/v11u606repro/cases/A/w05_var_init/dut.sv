package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
module dut(output logic [31:0] o);
  logic [63:0] v = p::f(5, 32);
  assign o = v[31:0];
endmodule
