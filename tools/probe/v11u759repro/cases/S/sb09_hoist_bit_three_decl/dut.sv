package pk;
  class node;
    int n;
    extern function new();
  endclass
  function node::new();
    bit a, b, c;
    a = 1; b = a; c = b; n = c;
  endfunction
endpackage
module top;
  pk::node h; initial h = new;
endmodule
