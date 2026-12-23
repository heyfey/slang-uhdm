package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  class comp;
    verb_t detail;
    extern function bit en();
    function void g(); detail = NONE; endfunction
  endclass
  function bit comp::en();
    verb_t detail;
    detail = LOW;
    return (detail != LOW);
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
