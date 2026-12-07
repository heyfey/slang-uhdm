package q;
  parameter int Q = 9;
endpackage
typedef int i_t;
class R;
  function void g(input i_t k = q::Q); endfunction
endclass
