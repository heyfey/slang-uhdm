package p;
  class ph;
    typedef int q_t[$][2];
    extern function void f();
  endclass
  function void ph::f();
    q_t x;
    foreach (x[i]) x[i][0] = i;
  endfunction
endpackage
module top;
endmodule
