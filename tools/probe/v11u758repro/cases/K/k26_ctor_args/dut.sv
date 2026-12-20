package pk;
  class node;
    typedef int e_t[$];
    int n;
    extern function new(int a);
  endclass
  function node::new(int a);
    e_t x;
    foreach (x[k]) n += a;
  endfunction
endpackage
module top;
  pk::node h; initial h = new(3);
endmodule
