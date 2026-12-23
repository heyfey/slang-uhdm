package p;
  typedef struct packed { logic [2:0] x; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
endpackage
module dut import p::*; (input logic d, output s_t o);
  always_comb begin
    o = '0;
    foreach (o.f[i]) foreach (o.f[i].x[j]) o.f[i].x[j] = d;
  end
endmodule
