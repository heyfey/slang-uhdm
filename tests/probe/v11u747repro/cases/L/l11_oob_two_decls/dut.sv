package p;
  class c;
    typedef int q_t[$];
    extern function void f();
  endclass
  function void c::f();
    q_t a, b;
    a.push_back(1);
    b = a;
  endfunction
endpackage
module top; endmodule
