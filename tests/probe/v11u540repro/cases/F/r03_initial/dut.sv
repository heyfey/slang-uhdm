package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
endpackage
module dut import p::*; (output s_t o);
  s_t v;
  initial begin
    v = '0;
    foreach (v.f[k]) v.f[k].b = 1'b1;
  end
  assign o = v;
endmodule
