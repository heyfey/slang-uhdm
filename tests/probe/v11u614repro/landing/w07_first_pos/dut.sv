package p;
  import "DPI-C" function int x(string re);
  function int f(logic [3:0] dg, string re); return x(re); endfunction
  function bit g(string e); return (f(1, e) == 0); endfunction
endpackage
