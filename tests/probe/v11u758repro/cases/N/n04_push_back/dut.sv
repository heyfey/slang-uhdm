package pk;
  class ph;
    typedef int q_t[$];
    int n;
    extern function void f();
  endclass
  function void ph::f();
    q_t x;
    x.push_back(1);
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
