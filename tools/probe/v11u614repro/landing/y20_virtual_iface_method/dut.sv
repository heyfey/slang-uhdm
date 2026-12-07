virtual class B;
  pure virtual function int g(int a = 1);
endclass
class R extends B;
  extern virtual function int g(int a = 1);
endclass
function int R::g(int a); return a; endfunction
