package p;
  import "DPI-C" function int x(string re);
  function int f(string re, logic [15:0] dg);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(e, "abcdefghijklmnopqrstuvwxyzABCDEFG") == 0);
  endfunction
endpackage
