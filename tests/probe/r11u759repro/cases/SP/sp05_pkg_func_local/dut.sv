package p;
  class base; endclass
  class res #(type T=int) extends base; endclass
  function automatic void f();
    res#(int) r;
    r = null;
  endfunction
endpackage
module top;
  initial p::f();
endmodule
