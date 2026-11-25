package p;
  typedef logic [1:0] v_t;
  typedef struct packed { v_t [3:0] f; logic g; } s_t;
endpackage
module dut import p::*; (input logic d, output s_t o);
  always_comb begin
    o = '0;
    foreach (o.f[i]) o.f[i][0] = d;
  end
endmodule
