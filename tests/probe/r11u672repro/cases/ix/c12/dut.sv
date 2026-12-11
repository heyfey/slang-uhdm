module dut(output logic x);
  typedef struct { int q[$]; } s_t;
  s_t s;
  always_comb x = s.q.size[0];
endmodule
