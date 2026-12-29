class C;
  int x;
  function void f();
    typedef struct packed {int a, b;} st_t;
    st_t ii;
    ii.b = x;
  endfunction
endclass

module top;
  C c = new;
  initial c.f();
endmodule
