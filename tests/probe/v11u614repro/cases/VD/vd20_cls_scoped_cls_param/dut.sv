typedef int i_t;
class B; parameter int BP = 2; endclass
class R;
  function void g(i_t k = B::BP); endfunction
endclass
