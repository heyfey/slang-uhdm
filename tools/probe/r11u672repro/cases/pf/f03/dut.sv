package aa;
  typedef struct packed { logic [10:0] vc; } s_t;
  function automatic s_t f;
    input s_t a;
    s_t y;
    f = y;
  endfunction
endpackage
