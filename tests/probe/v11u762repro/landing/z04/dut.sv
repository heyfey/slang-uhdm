package p;
  typedef enum { NONE = 0, LOW = 100, HIGH = 300 } verb_t;
  typedef enum bit [1:0] { RED, GREEN, BLUE } col_t;
  class root;
    typedef int unsigned size_t;
    typedef logic [3:0] nib_t;
  endclass
  class mid extends root;
  endclass
  class comp extends mid;
    verb_t detail;
    col_t col;
    extern function bit lo();
    extern function bit band();
    extern function int pick();
    extern function bit paint();
    function size_t size();
      return 0;
    endfunction
    function nib_t nib();
      return 4'h0;
    endfunction
  endclass
  function bit comp::lo();
    return (LOW == detail);
  endfunction
  function bit comp::band();
    return (detail >= LOW) && (detail < HIGH);
  endfunction
  function int comp::pick();
    return (detail == NONE) ? 1 : 2;
  endfunction
  function bit comp::paint();
    return (col != BLUE);
  endfunction
endpackage
module top;
  p::comp h;
  initial h = new;
endmodule
