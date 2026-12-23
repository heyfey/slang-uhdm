typedef struct packed { logic a; logic b; } e_t;
typedef struct { e_t f [2][3]; } s_t;
module dut (input logic d, output logic q);
  s_t v;
  always_comb begin
    foreach (v.f[i,j]) v.f[i][j].a = d;
  end
  assign q = v.f[0][0].a;
endmodule
