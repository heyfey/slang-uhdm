package p;
  class base; endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    base rsrc;
    bit found;
    found = 1'b0;
    rsrc = null;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
