package p;
  import "DPI-C" function int x(string re);
  typedef enum logic [3:0] { A, B } e_t;
  function int f(string re, e_t dg); return x(re); endfunction
  function bit g(string e); return (f(e, B) == 0); endfunction
endpackage
