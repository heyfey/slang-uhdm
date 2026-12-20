package p;
  class o;
    typedef bit edges_t[o];
    function void f2(); endfunction
  endclass
  class h;
    extern task f(o n);
  endclass
  task h::f(o n);
    o::edges_t e;
    e[n] = 1;
    foreach (e[k]) k.f2();
  endtask
endpackage
module top;
  p::h x; initial x = new;
endmodule
