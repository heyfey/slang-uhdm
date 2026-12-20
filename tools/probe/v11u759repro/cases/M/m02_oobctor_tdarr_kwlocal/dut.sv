package pk;
  class node;
    typedef bit e_t[string];
    int n;
    extern function new();
  endclass
  function node::new();
    e_t x;
    int cnt;
    foreach (x[k]) cnt++;
    n = cnt;
  endfunction
endpackage
module top;
  pk::node h; initial h = new;
endmodule
