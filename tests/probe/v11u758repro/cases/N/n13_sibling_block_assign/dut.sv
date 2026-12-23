package pk;
  class ph;
    typedef bit edges_t[ph];
    int n;
    extern function void f();
  endclass
  function void ph::f();
    edges_t x;
    begin
      x[this] = 1;
    end
    begin
      foreach (x[k]) n++;
    end
  endfunction
endpackage
module top;
endmodule
