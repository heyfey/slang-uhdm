module top;
  typedef struct packed { logic [3:0] x; } s_t;
  s_t vals[4];
  function automatic int f;
    int vals[$];
    int n;
    foreach (vals[i]) n += vals[i];
    return n;
  endfunction
  int r;
  initial r = f();
endmodule
