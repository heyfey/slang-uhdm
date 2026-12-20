package p;
  class comp;
    extern function new();
  endclass
  function comp::new();
    logic [3:0] n;
    n = 4'd1;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
