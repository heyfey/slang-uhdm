package pk;
  class node;
    typedef int unsigned tbl_t[string];
    extern function int total();
  endclass
  function int node::total();
    tbl_t names;
    int cnt;
    cnt = 0;
    foreach (names[key]) cnt++;
    return cnt;
  endfunction
endpackage
module top;
endmodule
