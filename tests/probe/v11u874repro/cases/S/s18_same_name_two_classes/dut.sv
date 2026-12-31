class c1;
  extern function int f(int a);
endclass
class c2;
  extern function int f(int a);
endclass
function int c2::f(int a);
  return a;
endfunction
