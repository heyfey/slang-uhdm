package p;
  typedef enum {A, B} e_t;
endpackage
module top;
  import p::*;
  function automatic int f();
    e_t a[$][string];
    return a.size();
  endfunction
  int r;
  initial r = f();
endmodule
