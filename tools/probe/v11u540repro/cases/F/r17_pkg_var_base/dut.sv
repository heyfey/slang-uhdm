package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
  s_t gv;
endpackage
module dut (input logic d, output logic y);
  always_comb begin
    foreach (p::gv.f[i]) p::gv.f[i].a = d;
  end
  assign y = p::gv.f[0].a;
endmodule
