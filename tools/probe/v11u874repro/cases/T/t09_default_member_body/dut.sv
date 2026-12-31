class c;
  int m;
  extern function int f(int a = m);
endclass
function int c::f(int a = m);
  return a;
endfunction
