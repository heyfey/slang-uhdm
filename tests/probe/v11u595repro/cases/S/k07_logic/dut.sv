package sp;
  typedef logic [3:0] base_t;
  interface class ic;
    typedef logic [3:0] T;
  endclass
  class C implements ic;
    function ic::T g(ic::T a);
      return a;
    endfunction
  endclass
endpackage
module top;
endmodule
