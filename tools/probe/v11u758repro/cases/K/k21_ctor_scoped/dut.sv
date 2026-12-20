package pk;
  class other;
    typedef bit e_t[string];
  endclass
  class node;
    int n;
    extern function new();
  endclass
  function node::new();
    other::e_t x;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
