package p;
  import "DPI-C" function int x(string re);
  function int f(string re, bit dg = 0);
    return x(re);
  endfunction
  function bit g(string e);
    return (f(.re(e), .dg(1'b1)) == 0);
  endfunction
endpackage
