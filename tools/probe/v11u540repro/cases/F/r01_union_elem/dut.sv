package p;
  typedef union packed { logic [1:0] a; logic [1:0] b; } e_t;
  typedef struct packed { e_t [3:0] f; logic [1:0] g; } s_t;
endpackage
module dut import p::*; (input logic [1:0] d, output s_t o);
  always_comb begin
    o = '0;
    foreach (o.f[i]) o.f[i].a = d;
  end
endmodule
