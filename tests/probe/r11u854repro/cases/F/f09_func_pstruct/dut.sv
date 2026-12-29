module top;
  int x;
  function int f();
    typedef struct packed {int a, b;} st_t;
    st_t ii;
    ii.b = x;
    return ii.a;
  endfunction
endmodule
