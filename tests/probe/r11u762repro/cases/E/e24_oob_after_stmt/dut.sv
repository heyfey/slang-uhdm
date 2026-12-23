package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  class comp;
    verb_t detail;
    int n;
    extern function bit en();
  endclass
  function bit comp::en();
    n = 1;
    return (detail != LOW);
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
