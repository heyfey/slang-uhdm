package p;
  typedef enum bit [1:0] { NONE = 0, LOW = 2 } verb_t;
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
