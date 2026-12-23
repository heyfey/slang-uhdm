package pk;
  class node;
    typedef bit e1_t[node];
    typedef e1_t e2_t;
    extern function void f();
  endclass
  function void node::f();
    e2_t x;
    foreach (x[k]) x[k] = 0;
  endfunction
endpackage
module top;
endmodule
