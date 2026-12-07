package p;
  import "DPI-C" function int x(string re);
  function int f(string re, logic dg);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(e, 2) == 0);
  endfunction
endpackage
