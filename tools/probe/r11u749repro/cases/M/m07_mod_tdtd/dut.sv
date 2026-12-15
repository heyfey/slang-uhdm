module top ();
  typedef int base_t;
  interface class ic;
    typedef base_t T;
  endclass
  class C;
    function void g(ic::T a);
    endfunction
  endclass
endmodule
