typedef struct { logic f [4]; logic g; } s_t;
module dut (input logic d, output logic q);
  s_t v;
  always_comb begin
    foreach (v.f[i]) v.f[i] = d;
  end
  assign q = v.f[0];
endmodule
