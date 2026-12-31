package pk;
  class C #(int P = 1);
    typedef int t;
  endclass
endpackage
module m;
  function pk::C #(8)::t f();
  endfunction
endmodule
