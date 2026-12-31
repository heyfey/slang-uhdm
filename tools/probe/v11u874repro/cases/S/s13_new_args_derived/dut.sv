class b;
  function new(int x);
  endfunction
endclass
class c extends b;
  extern function new(int a, int q = 2);
endclass
