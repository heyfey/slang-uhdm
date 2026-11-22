package p;
  task automatic t;
    int k = 3;
    #1 k = 4;
  endtask
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
