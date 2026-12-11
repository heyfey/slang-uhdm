package b;
  typedef logic [10:0] s_t;
endpackage
package aa;
  function automatic b::s_t f;
    input b::s_t a;
    b::s_t y;
    f = y;
  endfunction
endpackage
