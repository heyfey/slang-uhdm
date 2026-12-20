package pk;
  class ph;
    typedef bit edges_t[ph];
    int n;
    extern function void f();
  endclass
  function void ph::f();
    begin
      edges_t x;
      x[this] = 1;
      foreach (x[k]) n++;
    end
  endfunction
endpackage
module top;
endmodule
