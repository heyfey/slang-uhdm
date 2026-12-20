package p;
  typedef enum {A, B} e_t;
  class comp;
    extern function new();
  endclass
  function comp::new();
    enum {C, D} v;
    integer k;
    v = C;
    k = 1;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
