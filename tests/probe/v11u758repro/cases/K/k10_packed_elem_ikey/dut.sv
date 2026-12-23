package pk;
  class node;
    typedef logic [7:0] b_t[int];
    int n;
    extern function void g();
  endclass
  function void node::g();
    b_t x;
    foreach (x[k]) n += x[k];
  endfunction
endpackage
module top;
endmodule
