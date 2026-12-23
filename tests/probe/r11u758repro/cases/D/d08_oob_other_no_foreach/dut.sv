package p;
  class o;
    typedef bit edges_t[string];
  endclass
  class h;
    extern function void f();
  endclass
  function void h::f();
    o::edges_t x;
    x["a"] = 1;
  endfunction
endpackage
module top;
endmodule
