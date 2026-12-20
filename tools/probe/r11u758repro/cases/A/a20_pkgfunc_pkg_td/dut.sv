package p;
  typedef bit edges_t[string];
  function void f();
    edges_t x;
    foreach (x[i]) x.delete(i);
  endfunction
endpackage
module top;
endmodule
