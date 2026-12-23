package p;
  class c;
    typedef c q_t[$];
    extern function void f();
  endclass
  function void c::f();
    q_t loc;
    loc.push_back(this);
  endfunction
endpackage
module top; endmodule
