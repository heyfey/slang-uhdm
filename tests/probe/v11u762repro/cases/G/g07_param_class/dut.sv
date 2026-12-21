package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  function bit f(bit b);
    return b;
  endfunction
  class comp #(int W = 1);
    verb_t detail;
    extern function bit en();
  endclass
  function bit comp::en();
    return (detail != LOW);
  endfunction
endpackage
module top;
  p::comp #(2) h; initial h = new;
endmodule
