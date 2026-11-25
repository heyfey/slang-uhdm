package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; logic [1:0] g; } s_t;
endpackage
module dut import p::*; (input logic d, output s_t o);
  s_t v;
  always_comb begin
    v = '0;
    foreach (v.f[i]) v.f[i].a = d;
  end
  assign o = v;
endmodule
