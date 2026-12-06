package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x, int unsigned y);
    f = '{a: x, b: y};
  endfunction
endpackage
module dut(output logic [31:0] o);
  localparam logic [63:0] C = p::f(5, 32) | p::f(1, 2);
  assign o = 0;
endmodule
