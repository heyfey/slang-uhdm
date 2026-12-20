package pk;
  class node;
    int n;
    extern function new();
  endclass
  function node::new();
    int a;
    a = 1; n = a;
  endfunction
endpackage
module top;
  pk::node h; initial h = new;
endmodule
