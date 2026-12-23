package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  typedef struct packed { logic [15:0] a; logic [15:0] b; } half_t;
  function automatic logic [63:0] f(int unsigned x, int unsigned y);
    cfg_t t;
    t = '{a: x, b: y};
    f = t;
  endfunction
endpackage
module dut(output logic [63:0] o);
  localparam logic [63:0] C = p::f(5, 32);
  assign o = 0;
endmodule
