package p;
  class base; endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    base b = new;
    b = null;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
