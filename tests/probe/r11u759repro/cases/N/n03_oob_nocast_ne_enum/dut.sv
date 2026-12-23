package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  class comp;
    verb_t detail = NONE;
    extern function bit en();
  endclass
  function bit comp::en();
    return (detail != NONE);
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
