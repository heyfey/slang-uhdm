interface class ic;
  typedef int T;
endclass
class C;
  function ic::T g(ic::T a);
    return a;
  endfunction
endclass
module top;
endmodule
