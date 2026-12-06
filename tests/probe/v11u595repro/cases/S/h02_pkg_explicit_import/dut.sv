package sp;
  interface class ic;
    typedef int T;
  endclass
endpackage
import sp::ic;
class C implements ic;
  function ic::T g(ic::T a);
    return a;
  endfunction
endclass
module top;
endmodule
