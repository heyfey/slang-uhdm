module dut (output int o);
  typedef struct { int lo; int hi; } pair_t;
  pair_t p = '{5, 6};
  assign o = p.hi;
endmodule
