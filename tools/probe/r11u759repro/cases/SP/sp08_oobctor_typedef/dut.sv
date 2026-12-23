package p;
  class base; endclass
  class res #(type T=int) extends base; endclass
  typedef res#(int) ri_t;
  class comp;
    extern function new();
  endclass
  function comp::new();
    ri_t r;
    r = null;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
