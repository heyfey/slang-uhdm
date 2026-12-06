package sp;
  interface class ic;
    typedef int T;
  endclass
  class C;
    function int g(int a);
      ic::T v;
      v = ic::T'(a);
      return v;
    endfunction
  endclass
endpackage
module top;
endmodule
