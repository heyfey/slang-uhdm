package sp;
  interface class ic;
    typedef int T;
  endclass
endpackage
class C;
  function sp::ic::T g(sp::ic::T a);
    return a;
  endfunction
endclass
module top;
endmodule
