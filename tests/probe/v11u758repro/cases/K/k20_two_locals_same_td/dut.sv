package pk;
  class node;
    typedef int e_t[string];
    int n;
    extern function void g();
  endclass
  function void node::g();
    e_t x, y;
    foreach (x[k]) n += 1;
    foreach (y[k]) n += 2;
  endfunction
endpackage
module top;
endmodule
