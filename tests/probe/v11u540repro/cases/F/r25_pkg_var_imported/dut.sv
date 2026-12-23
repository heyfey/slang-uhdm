package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
  s_t gv;
endpackage
module dut import p::*; (input logic d, output logic y);
  always_comb begin
    foreach (gv.f[i]) gv.f[i].a = d;
  end
  assign y = gv.f[0].a;
endmodule
