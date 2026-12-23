package p;
  class o;
    typedef int q_t[3];
  endclass
  class h;
    extern function void f();
  endclass
  function void h::f();
    o::q_t x;
    foreach (x[i]) x[i] = i;
  endfunction
endpackage
module top;
endmodule
