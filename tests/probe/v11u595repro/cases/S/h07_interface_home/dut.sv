interface ifc;
  interface class ic;
    typedef int T;
  endclass
  class C implements ic;
    function ic::T g(ic::T a);
      return a;
    endfunction
  endclass
endinterface
module top;
  ifc u();
endmodule
