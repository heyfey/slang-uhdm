package p;
class pol;
  typedef int rs_t;
endclass
class rec;
  int y;
  function void f();
    y = $bits(pol::rs_t);
  endfunction
endclass
endpackage
