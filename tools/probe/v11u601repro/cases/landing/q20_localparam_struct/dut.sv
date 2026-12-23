module dut (output int o);
  typedef struct { int lo; int hi; } pair_t;
  localparam pair_t P = '{1, 2};
  assign o = P.hi;
endmodule
