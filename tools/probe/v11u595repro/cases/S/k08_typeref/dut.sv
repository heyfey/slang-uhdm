package sp;
  typedef int base_t;
  interface class ic;
    typedef type(base_t) T;
  endclass
  class C implements ic;
    function ic::T g(ic::T a);
      return a;
    endfunction
  endclass
endpackage
module top;
endmodule
