package p;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  function automatic cfg_t f(int unsigned x);
    if (x > 3) f = '{a: x, b: 1};
    else f = '{a: 0, b: x};
  endfunction
endpackage
module dut(output logic [31:0] o);
  import p::*;
  localparam cfg_t C = f(5);
  assign o = 0;
endmodule
