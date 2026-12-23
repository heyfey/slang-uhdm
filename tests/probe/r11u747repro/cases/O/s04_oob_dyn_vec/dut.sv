package p;
  class ph;
    typedef logic [7:0] q_t[];
    extern function void f();
  endclass
  function void ph::f();
    ph::q_t loc;
    int k;
    k = 0;
  endfunction
endpackage
module top; endmodule
