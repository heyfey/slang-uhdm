package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  typedef struct packed { logic [15:0] a; logic [15:0] b; } half_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
module dut(output logic [63:0] o);
  assign o[31:0] = p::f(5, 32);
  assign o[63:32] = 0;
endmodule
