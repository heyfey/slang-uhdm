// K1: an extern function prototype WITH its out-of-block body (the base)
class c;
  extern function int f(int a);
endclass
function int c::f(int a);
  return a;
endfunction
