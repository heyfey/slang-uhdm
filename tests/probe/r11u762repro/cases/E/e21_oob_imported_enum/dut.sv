package q;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
endpackage
package p;
  import q::*;
  class comp;
    verb_t detail;
    extern function bit en();
  endclass
  function bit comp::en();
    return (detail != LOW);
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
