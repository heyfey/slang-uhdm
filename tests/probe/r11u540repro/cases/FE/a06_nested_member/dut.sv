package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } in_t;
  typedef struct packed { in_t x; logic g; } s_t;
endpackage
module dut import p::*; (input logic d, output s_t o);
  always_comb begin
    o = '0;
    foreach (o.x.f[i]) o.x.f[i].b = d;
  end
endmodule
