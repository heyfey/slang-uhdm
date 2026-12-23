package p;
  class o;
    typedef bit edges_t[string];
  endclass
endpackage
module top;
  function void f();
    p::o::edges_t x;
    foreach (x[i]) x.delete(i);
  endfunction
endmodule
