interface class ic;
  typedef int T;
endclass
module top;
  function ic::T g(ic::T a);
    return a;
  endfunction
endmodule
