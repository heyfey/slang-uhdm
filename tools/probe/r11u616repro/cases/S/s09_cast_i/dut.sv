package p;
class pol;
  typedef int rs_t;
endclass
class rec;
  int y;
  function void f();
    y = int'(pol::rs_t'(3));
  endfunction
endclass
endpackage
