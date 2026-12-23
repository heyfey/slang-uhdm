package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  function bit f(bit b);
    return b;
  endfunction
  class comp;
    verb_t detail;
    extern function bit en();
  endclass
  function bit comp::en();
    case (detail)
      LOW: return 1;
      default: return 0;
    endcase
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
