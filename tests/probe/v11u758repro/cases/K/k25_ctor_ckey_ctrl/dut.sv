package pk;
  class ph;
    typedef bit edges_t[ph];
    int n;
    extern function void g();
  endclass
  function void ph::g();
    edges_t x;
    foreach (x[k]) n++;
  endfunction
endpackage
module top;
endmodule
