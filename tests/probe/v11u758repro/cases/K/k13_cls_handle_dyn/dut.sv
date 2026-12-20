package pk;
  class node;
    typedef node kids_t[];
    int v;
    extern function int g();
  endclass
  function int node::g();
    kids_t x;
    int s;
    s = 0;
    foreach (x[i]) s += x[i].v;
    return s;
  endfunction
endpackage
module top;
endmodule
