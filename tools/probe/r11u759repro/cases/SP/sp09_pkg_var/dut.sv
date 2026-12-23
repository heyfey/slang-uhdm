package p;
  class base; endclass
  class res #(type T=int) extends base; endclass
  res#(int) r;
endpackage
module top;
  initial p::r = null;
endmodule
