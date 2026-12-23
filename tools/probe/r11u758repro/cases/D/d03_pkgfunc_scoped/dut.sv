package p;
  class o;
    typedef bit edges_t[string];
  endclass
  function void f();
    o::edges_t x;
    foreach (x[i]) x.delete(i);
  endfunction
endpackage
module top;
endmodule
