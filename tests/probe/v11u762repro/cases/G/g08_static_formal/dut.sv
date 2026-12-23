package p;
  typedef enum { NONE = 0, LOW = 100 } verb_t;
  function bit f(bit b);
    return b;
  endfunction
  class comp;
    extern static function bit en(verb_t d);
  endclass
  function bit comp::en(verb_t d);
    return (d != LOW);
  endfunction
endpackage
module top;
  initial void'(p::comp::en(p::NONE));
endmodule
