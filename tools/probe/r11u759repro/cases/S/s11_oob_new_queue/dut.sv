package p;
  class base; endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    base q[$];
    q.delete();
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
