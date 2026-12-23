module dut (output int o);
  typedef struct { int x; int y; } in_t;
  typedef struct { int a; in_t in; } out_t;
  out_t s = '{1, '{2, 3}};
  assign o = s.in.y;
endmodule
