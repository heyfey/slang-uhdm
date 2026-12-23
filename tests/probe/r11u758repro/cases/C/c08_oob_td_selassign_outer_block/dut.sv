package p;
  class ph;
    typedef bit edges_t[ph];
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    x[this] = 1;
    begin
      foreach (x[s]) x.delete(s);
    end
  endfunction
endpackage
module top;
  p::ph h; initial h = new;
endmodule
