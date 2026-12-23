package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
endpackage
module top;
  import p::*;
  class comp;
    verb_t detail;
    extern function bit en();
  endclass
  function bit comp::en();
    return (detail != LOW);
  endfunction
  comp h; initial h = new;
endmodule
