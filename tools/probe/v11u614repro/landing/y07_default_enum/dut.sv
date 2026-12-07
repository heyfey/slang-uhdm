typedef enum { A, B } e_t;
class R;
  extern function void g(e_t e = B);
endclass
function void R::g(e_t e); endfunction
