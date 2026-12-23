// § repStructPatRebuild557: a replicated struct pattern assigned in a process
module top;
  typedef struct { int a, b, c; } t_t;
  t_t s;
  initial s = '{3{2}};
endmodule
