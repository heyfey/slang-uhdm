package pk;
  class node;
    int n;
    extern function new();
  endclass
  function node::new();
    int q[$];
    int cnt;
    foreach (q[k]) cnt += q[k];
    n = cnt;
  endfunction
endpackage
module top;
  pk::node h; initial h = new;
endmodule
