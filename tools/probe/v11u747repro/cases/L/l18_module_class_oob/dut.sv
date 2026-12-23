module top;
  class c;
    typedef int q_t[$];
    extern function void f();
  endclass
  function void c::f();
    q_t loc;
    loc.push_back(1);
  endfunction
endmodule
