typedef struct packed { logic a; logic b; } e_t;
typedef struct { e_t [1:0] f [4]; } s_t;
module dut (input logic d, output logic q);
  s_t v;
  always_comb begin
    foreach (v.f[i]) v.f[i][0].a = d;
  end
  assign q = v.f[0][0].a;
endmodule
