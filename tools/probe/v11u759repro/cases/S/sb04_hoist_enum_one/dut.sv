package pk;
  class node;
    int n;
    extern function new();
  endclass
  function node::new();
    enum {A, B} e;
    e = B; n = e;
  endfunction
endpackage
module top;
  pk::node h; initial h = new;
endmodule
