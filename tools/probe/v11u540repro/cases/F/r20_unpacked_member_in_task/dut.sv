typedef struct packed { logic a; logic b; } e_t;
typedef struct { e_t f [4]; } s_t;
module dut (input logic d, output logic q);
  s_t v;
  task automatic t();
    foreach (v.f[i]) v.f[i].a = d;
  endtask
  always_comb t();
  assign q = v.f[0].a;
endmodule
