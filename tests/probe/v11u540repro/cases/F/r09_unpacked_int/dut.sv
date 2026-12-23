typedef struct { int f [4]; } s_t;
module dut (input int d, output int q);
  s_t v;
  always_comb begin
    foreach (v.f[i]) v.f[i] = d + i;
  end
  assign q = v.f[1];
endmodule
