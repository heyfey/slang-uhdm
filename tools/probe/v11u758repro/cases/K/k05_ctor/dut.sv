package pk;
  class node;
    typedef bit e_t[string];
    int n;
    extern function new();
  endclass
  function node::new();
    e_t x;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
