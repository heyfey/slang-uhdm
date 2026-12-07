class base; endclass
class R;
  extern function void g(string s, base b = null);
endclass
function void R::g(string s, base b = null);
endfunction
