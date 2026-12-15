package p;
  class q;
    function void f();
      ph::q_t loc;
      int k;
      k = 0;
    endfunction
  endclass
  class ph;
    typedef int q_t[$];
  endclass
endpackage
module top; endmodule
