typedef struct { int f [$]; } s_t;
module dut (output int q);
  s_t v;
  initial begin
    v.f.push_back(1);
    foreach (v.f[i]) v.f[i] = i;
  end
  assign q = 0;
endmodule
