package p;
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit found;
    found = 1'b1;
  endfunction
endpackage
module top;
  import p::*;
  comp h; initial h = new;
endmodule
