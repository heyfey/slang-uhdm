package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
endpackage
module dut import p::*; (input s_t d, output logic y);
  function automatic logic t(input s_t x);
    logic r;
    r = 1'b0;
    foreach (x.f[i]) r = r ^ x.f[i].a;
    return r;
  endfunction
  assign y = t(d);
endmodule
