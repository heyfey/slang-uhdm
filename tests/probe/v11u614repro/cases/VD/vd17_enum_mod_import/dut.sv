package p;
  typedef enum {A0, A1} e_t;
  function void g(e_t k = A1); endfunction
endpackage
module top;
  import p::*;
endmodule
