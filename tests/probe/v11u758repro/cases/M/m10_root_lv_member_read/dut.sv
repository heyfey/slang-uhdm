package pk;
  class ph;
    typedef bit edges_t[ph];
    int id;
    int n;
    extern function void f();
  endclass
  function void ph::f();
    edges_t pred;
    foreach (pred[p]) n += p.id;
  endfunction
endpackage
module top;
endmodule
