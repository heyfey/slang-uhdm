typedef logic [3:0] n_t;
class R;
  extern function void g(n_t a = 4'd3);
endclass
function void R::g(n_t a); endfunction
