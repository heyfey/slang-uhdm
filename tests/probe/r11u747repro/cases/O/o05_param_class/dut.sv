package p;
  class ph #(type T = int);
    typedef T q_t[$];
    extern function void f();
  endclass
  function void ph::f();
    q_t loc;
    loc.delete();
  endfunction
endpackage
module top; endmodule
