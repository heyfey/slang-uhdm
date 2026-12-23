package pk;
  class node;
    typedef bit e_t[int];
    logic [3:0] last;
    extern function new();
  endclass
  function node::new();
    e_t x;
    logic [3:0] v;
    foreach (x[k]) v = k;
    last = v;
  endfunction
endpackage
module top;
  pk::node h; initial h = new;
endmodule
