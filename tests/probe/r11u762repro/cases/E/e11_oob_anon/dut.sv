package p;
  typedef int unused_t;
  class comp;
    enum { NONE = 0, LOW = 100 } detail;
    extern function bit en();
  endclass
  function bit comp::en();
    return (detail != LOW);
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
