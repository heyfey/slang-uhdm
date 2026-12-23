module top ();
  interface class ic;
    typedef enum {A, B} T;
  endclass
  class C;
    function void g(ic::T a);
    endfunction
  endclass
endmodule
