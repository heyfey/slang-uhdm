package p;
  task t;
    input int a;
    int k = a;
    #1 k = 3;
  endtask
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
