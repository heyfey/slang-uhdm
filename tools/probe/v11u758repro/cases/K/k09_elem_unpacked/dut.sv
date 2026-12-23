package pk;
  class node;
    typedef int row_t[4];
    typedef row_t tbl_t[string];
    int n;
    extern function void g();
  endclass
  function void node::g();
    tbl_t x;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
