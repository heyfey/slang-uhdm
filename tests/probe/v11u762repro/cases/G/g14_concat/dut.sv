package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  function bit f(bit b);
    return b;
  endfunction
  class comp;
    verb_t detail;
    extern function bit [1:0] en();
  endclass
  function bit [1:0] comp::en();
    return {detail == LOW, 1'b0};
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
