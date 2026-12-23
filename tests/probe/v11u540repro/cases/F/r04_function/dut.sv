package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
endpackage
module dut import p::*; (input s_t d, output s_t o);
  function automatic s_t t(input s_t x);
    s_t v;
    v = x;
    foreach (v.f[i]) v.f[i].a = ~x.f[i].a;
    return v;
  endfunction
  assign o = t(d);
endmodule
