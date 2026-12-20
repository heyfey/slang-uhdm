package pk;
  class node;
    typedef bit e_t[node];
    int n;
    extern function new();
  endclass
  function node::new();
    e_t x;
    node h;
    foreach (x[k]) h = k;
    if (h != null) n = 1;
  endfunction
endpackage
module top;
  pk::node h; initial h = new;
endmodule
