package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  function bit f(bit b);
    return b;
  endfunction
  class comp;
    verb_t detail;
    extern function bit en();
  endclass
  function bit comp::en();
    return (f(detail == LOW) != f(0));
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
