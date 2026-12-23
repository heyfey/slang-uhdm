package p;
  import "DPI-C" function int x(string re);
  function int f(string re, logic [3:0] dg);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(e, 64'hFFFF_FFFF_FFFF_FFFF) == 0);
  endfunction
endpackage
