class c;
  int x;
  extern function int f(int a);
  function int g();
    return x;
  endfunction
  extern task t();
  int y;
endclass
function int c::f(int a);
  return a;
endfunction
