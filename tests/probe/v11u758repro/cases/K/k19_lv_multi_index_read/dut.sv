package pk;
  class node;
    typedef int e_t[string];
    typedef int f_t[string];
    int n;
    extern function void g();
  endclass
  function void node::g();
    e_t x;
    f_t y;
    foreach (x[k]) n += y[k];
  endfunction
endpackage
module top;
endmodule
