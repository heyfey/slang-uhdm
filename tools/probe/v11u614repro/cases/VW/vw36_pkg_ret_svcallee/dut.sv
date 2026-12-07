package p;
  function int f(bit [3:0] dg, logic [3:0] lg);
    return dg + lg;
  endfunction
  function int g(int e);
    return f(17, 17) + e;
  endfunction
endpackage
