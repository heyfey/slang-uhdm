package p;
  task automatic t;
    input int a;
    output int b;
    int k = a;
    b = k;
  endtask
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
