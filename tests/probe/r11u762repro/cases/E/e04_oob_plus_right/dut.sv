package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  class comp;
    verb_t detail;
    extern function int en();
  endclass
  function int comp::en();
    return (detail + LOW);
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
