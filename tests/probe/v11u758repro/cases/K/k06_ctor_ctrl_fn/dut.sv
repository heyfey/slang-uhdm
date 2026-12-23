package pk;
  class node;
    typedef bit e_t[string];
    int n;
    extern function void g();
  endclass
  function void node::g();
    e_t x;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
