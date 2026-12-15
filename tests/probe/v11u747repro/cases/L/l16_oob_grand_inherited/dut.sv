package p;
  class a;
    typedef int q_t[$];
  endclass
  class b extends a; endclass
  class c extends b;
    extern function void f();
  endclass
  function void c::f();
    q_t loc;
    loc.push_back(1);
  endfunction
endpackage
module top; endmodule
