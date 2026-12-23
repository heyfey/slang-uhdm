package pk;
  class pc #(type T = int);
    typedef T arr_t[$];
  endclass
  class node;
    extern function int f();
  endclass
  function int node::f();
    pc#(int)::arr_t x;
    int s;
    s = 0;
    foreach (x[k]) s += x[k];
    return s;
  endfunction
endpackage
module top;
endmodule
