package p;
  task t;
    int k = 2;
    #1 k = 3;
  endtask
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
