package p;
  enum { NONE = 0, LOW = 100 } g;
  class comp;
    int detail;
    extern function bit en();
  endclass
  function bit comp::en();
    return (detail != LOW);
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
