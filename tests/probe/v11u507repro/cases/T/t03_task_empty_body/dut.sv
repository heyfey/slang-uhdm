package p;
  task automatic t;
    input int a;
    int k = a;
  endtask
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
