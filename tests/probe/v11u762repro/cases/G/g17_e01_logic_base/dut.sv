package p;
  typedef enum logic [7:0] { NONE = 8'h0, LOW = 8'h64 } verb_t;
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
