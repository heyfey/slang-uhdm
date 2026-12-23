package p;
  class base; endclass
  class res #(type T=int) extends base; endclass
  class comp;
    res#(int) r;
  endclass
endpackage
module top;
  p::comp h; initial h = new;
endmodule
