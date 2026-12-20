package p;
  class base; endclass
  class res #(type T=int) extends base; endclass
endpackage
module top;
  p::res#(int) r;
  initial r = null;
endmodule
