package pk;
  class node;
    int n;
    extern function new();
  endclass
  function node::new();
    int a, b;
    a = 1; b = a; n = b;
  endfunction
endpackage
module top;
  pk::node h; initial h = new;
endmodule
