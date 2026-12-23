class base; endclass
class R;
  extern function void g(base b = null);
  extern function void h(base b = null);
endclass
function void R::h(base b = null); endfunction
function void R::g(base b); endfunction
