package p;
  class base; endclass
  class R;
    extern function void g(base b = null, int n = 0);
  endclass
  function void R::g(base b, int n); endfunction
endpackage
