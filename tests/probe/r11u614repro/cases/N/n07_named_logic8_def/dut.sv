package p;
  import "DPI-C" function int x(string re);
  function int f(string re, logic [7:0] dg = 0);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(.re(e), .dg(1)) == 0);
  endfunction
endpackage
