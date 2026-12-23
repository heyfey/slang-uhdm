package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  class comp;
    verb_t detail;
    extern function bit en();
  endclass
  function bit comp::en();
    return (detail != LOW);
  endfunction
endpackage
package u1;
  import p::*;
  class c1 extends comp;
  endclass
endpackage
package u2;
  import p::*;
endpackage
module top;
  u1::c1 h; initial h = new;
endmodule
