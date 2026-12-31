virtual class c;
  extern virtual function int f(int a, output bit [1:0] b, input int d = 3);
endclass
function int c::f(int a, output bit [1:0] b, input int d = 3);
  return a;
endfunction
