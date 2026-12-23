package p;
  class ph;
    typedef bit edges_t[ph];
    extern function void f();
  endclass
  function void ph::f();
    edges_t loc;
    loc.delete();
  endfunction
endpackage
module top; endmodule
