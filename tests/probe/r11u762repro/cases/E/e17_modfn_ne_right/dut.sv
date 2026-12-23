package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
endpackage
module top;
  import p::*;
  function automatic bit en(verb_t detail);
    return (detail != LOW);
  endfunction
  initial $display(en(NONE));
endmodule
