package b;
  typedef struct packed { logic [10:0] vc; } s_t;
endpackage
package aa;
  function automatic b::s_t f;
    input b::s_t a;
    b::s_t y;
    return y;
  endfunction
endpackage
