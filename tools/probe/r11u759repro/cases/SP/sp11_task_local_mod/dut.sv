package p;
  class base; endclass
  class res #(type T=int) extends base; endclass
endpackage
module top;
  task automatic t();
    p::res#(int) r;
    r = null;
  endtask
  initial t();
endmodule
