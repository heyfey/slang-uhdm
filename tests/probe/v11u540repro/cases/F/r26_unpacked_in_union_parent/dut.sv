package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
  typedef struct packed { s_t [1:0] m; } t_t;
endpackage
module dut import p::*; (input logic d, output t_t o);
  always_comb begin
    o = '0;
    foreach (o.m[1].f[i]) o.m[1].f[i].a = d;
  end
endmodule
