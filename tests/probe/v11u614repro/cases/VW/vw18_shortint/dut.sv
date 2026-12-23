package p;
  import "DPI-C" function int x(string re);
  function int f(string re, shortint dg);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(e, 1) == 0);
  endfunction
endpackage
