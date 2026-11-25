module dut (input logic d, output logic [7:0] q);
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
  s_t v;
  always_comb begin
    v = '0;
    foreach (v.f[i]) v.f[i].a = d;
  end
  assign q = v;
endmodule
