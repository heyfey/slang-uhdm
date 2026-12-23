package p;
  class comp;
    extern function new();
  endclass
  function comp::new();
    int n;
    n = 1;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
