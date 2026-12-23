class base; endclass
class R;
  extern function void g(base b = null);
endclass
function void R::g(base b = null); endfunction
