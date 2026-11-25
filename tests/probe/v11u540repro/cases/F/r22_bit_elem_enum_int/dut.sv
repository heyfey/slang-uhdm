package p;
  typedef enum int {A, B} e_t;
  typedef struct packed { e_t [1:0] f; } s_t;
endpackage
module dut import p::*; (output s_t o);
  always_comb begin
    o = '0;
    foreach (o.f[i]) o.f[i] = B;
  end
endmodule
