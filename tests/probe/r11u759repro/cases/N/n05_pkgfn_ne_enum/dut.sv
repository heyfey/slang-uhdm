package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  function automatic bit en(verb_t detail);
    return (detail != NONE);
  endfunction
endpackage
module top;
  initial $display(p::en(p::LOW));
endmodule
