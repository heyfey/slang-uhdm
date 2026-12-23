package p;
  import "DPI-C" function int x(string re);
  function int f(string re, bit [3:0] dg, logic [3:0] lg);
    return x(re);
  endfunction
  class C;
    function bit g(string e);
      return (f(e, 17, 17) == 0);
    endfunction
  endclass
endpackage
