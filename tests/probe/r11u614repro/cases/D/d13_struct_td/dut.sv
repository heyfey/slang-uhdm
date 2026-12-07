typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;
class R;
  function void g(st_t s = '0); endfunction
endclass
