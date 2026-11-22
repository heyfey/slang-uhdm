package p;
  class c;
    extern task t;
  endclass
  task c::t;
    int k = 2;
    string s = "a";
    if (k) k = 3;
    s = "b";
  endtask
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
