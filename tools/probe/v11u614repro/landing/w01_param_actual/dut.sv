package p;
  import "DPI-C" function int x(string re);
  parameter int P = 1;
  function int f(string re, logic [3:0] dg); return x(re); endfunction
  function bit g(string e); return (f(e, P) == 0); endfunction
endpackage
