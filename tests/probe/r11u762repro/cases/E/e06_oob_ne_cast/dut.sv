package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  class comp;
    int unsigned detail;
    extern function bit en();
  endclass
  function bit comp::en();
    return (verb_t'(detail) != LOW);
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
