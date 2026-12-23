package pk;
  class ph;
    typedef bit edges_t[ph];
    int n;
    extern function new();
  endclass
  function ph::new();
    edges_t x;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
