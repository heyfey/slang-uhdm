class base; endclass
class R;
  extern function void g(int a, base b = null);
endclass
function void R::g(int a, base b); endfunction
