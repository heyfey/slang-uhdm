// K1: one extern prototype without a body between two with bodies, and an in-class method
class c;
  extern function int f(int a);
  extern function int g(int a);
  function int h(); return 1; endfunction
  extern task t();
endclass
function int c::f(int a);
  return a;
endfunction
task c::t();
endtask
