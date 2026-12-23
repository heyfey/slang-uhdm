package pk;
  class node;
    typedef int e_t[$];
    int n;
    extern function new(int a);
  endclass
  function node::new(int a);
    e_t x;
    bit seen;
    foreach (x[k]) begin n += a; seen = 1; end
  endfunction
endpackage
module top;
  pk::node h; initial h = new(3);
endmodule
