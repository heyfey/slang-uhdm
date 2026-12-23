package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  function automatic bit en(verb_t detail);
    return (detail != LOW);
  endfunction
endpackage
module top;
  initial $display(p::en(p::NONE));
endmodule
