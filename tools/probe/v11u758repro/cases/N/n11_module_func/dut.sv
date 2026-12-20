module top;
  typedef bit edges_t[string];
  function int f();
    edges_t x;
    int n;
    n = 0;
    x["a"] = 1;
    foreach (x[k]) n++;
    return n;
  endfunction
endmodule
