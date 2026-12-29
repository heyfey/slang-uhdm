module top;
  int x;
  function automatic int f(int v);
    typedef struct packed {int a, b;} st_t;
    st_t ii;
    ii.b = v;
    return ii.b;
  endfunction
  initial x = f(3);
endmodule
