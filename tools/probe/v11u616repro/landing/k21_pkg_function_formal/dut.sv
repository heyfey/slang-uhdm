package p;
class C;
  typedef logic [7:0] T;
endclass
class U;
  C::T x;
endclass
function automatic int f(C::T a);
  return a;
endfunction
endpackage
