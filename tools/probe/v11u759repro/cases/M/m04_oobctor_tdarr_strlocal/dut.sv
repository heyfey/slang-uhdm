package pk;
  class node;
    typedef bit e_t[string];
    string last;
    extern function new();
  endclass
  function node::new();
    e_t x;
    string s;
    foreach (x[k]) s = k;
    last = s;
  endfunction
endpackage
module top;
  pk::node h; initial h = new;
endmodule
