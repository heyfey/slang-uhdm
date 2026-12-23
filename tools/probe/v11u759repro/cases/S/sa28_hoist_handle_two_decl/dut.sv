package pk;
  class item; int id; endclass
  class node;
    int n;
    extern function new();
  endclass
  function node::new();
    item a, b;
    a = new; b = a; n = b.id;
  endfunction
endpackage
module top;
  pk::node h; initial h = new;
endmodule
