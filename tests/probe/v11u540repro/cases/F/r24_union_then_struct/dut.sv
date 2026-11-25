package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
  typedef union packed { s_t s; logic [7:0] g; } u_t;
endpackage
module dut import p::*; (input logic d, output u_t o);
  always_comb begin
    o = '0;
    foreach (o.s.f[i]) o.s.f[i].a = d;
  end
endmodule
