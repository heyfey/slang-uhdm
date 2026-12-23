package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef e_t [3:0] ea_t;
  typedef struct packed { ea_t f; } s_t;
endpackage
module dut import p::*; (input logic d, output s_t o);
  always_comb begin
    o = '0;
    foreach (o.f[i]) o.f[i].a = d;
  end
endmodule
