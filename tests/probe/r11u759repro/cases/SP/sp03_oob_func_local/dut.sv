package p;
  class base; endclass
  class res #(type T=int) extends base; endclass
  class comp;
    extern function void f();
  endclass
  function void comp::f();
    res#(int) r;
    r = null;
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
