package p;
  class base; endclass
  class res #(type T=int) extends base; endclass
  class comp;
    function void f();
      res#(int) r;
      r = null;
    endfunction
  endclass
endpackage
module top;
  p::comp h; initial h = new;
endmodule
