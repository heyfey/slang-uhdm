package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  class comp;
    verb_t detail;
    extern function bit en();
  endclass
  function bit comp::en();
    detail = LOW; return 1;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
