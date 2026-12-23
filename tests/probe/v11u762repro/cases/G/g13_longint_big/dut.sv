package p;
  typedef enum longint unsigned { NONE = 0, BIG = 64'hFFFF_FFFF_FFFF_FFF0 } verb_t;
  class comp;
    verb_t detail;
    extern function bit en();
  endclass
  function bit comp::en();
    return (detail != BIG);
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
