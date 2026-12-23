package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  class comp;
    int unsigned detail = NONE;
    function bit en();
      return (verb_t'(detail) != NONE);
    endfunction
  endclass
endpackage
module top;
  p::comp h; initial h = new;
endmodule
